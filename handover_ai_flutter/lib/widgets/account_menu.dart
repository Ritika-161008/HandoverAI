import 'dart:async';

// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Authenticated user details retrieved from Serverpod, when available.
class AccountProfile {
  const AccountProfile({this.displayName, this.email});

  final String? displayName;
  final String? email;
}

typedef AccountProfileLoader = Future<AccountProfile?> Function();
typedef SignOutHandler = Future<bool> Function();

enum _AccountMenuAction { signOut }

/// Displays the authenticated user's profile (when available) and sign-out action.
class AccountMenu extends StatefulWidget {
  const AccountMenu({
    super.key,
    required this.onSignOut,
    this.loadProfile,
    this.compact = false,
  });

  final SignOutHandler onSignOut;
  final AccountProfileLoader? loadProfile;
  final bool compact;

  @override
  State<AccountMenu> createState() => _AccountMenuState();
}

class _AccountMenuState extends State<AccountMenu> {
  AccountProfile? _profile;
  bool _isLoadingProfile = false;

  @override
  void initState() {
    super.initState();
    if (widget.loadProfile != null) {
      unawaited(_fetchProfile());
    }
  }

  Future<void> _fetchProfile() async {
    setState(() => _isLoadingProfile = true);
    try {
      final profile = await widget.loadProfile!.call();
      if (!mounted) return;
      setState(() {
        _profile = profile;
        _isLoadingProfile = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _isLoadingProfile = false);
    }
  }

  Future<void> _confirmAndSignOut() async {
    final messenger = ScaffoldMessenger.of(context);
    final result = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) => _SignOutDialog(onSignOut: widget.onSignOut),
    );
    if (result == null) return;
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          result
              ? 'Signed out.'
              : 'Signed out locally. Could not reach the server to revoke the session.',
        ),
      ),
    );
  }

  String get _primaryLabel {
    final name = _profile?.displayName?.trim();
    if (name != null && name.isNotEmpty) return name;
    final email = _profile?.email?.trim();
    if (email != null && email.isNotEmpty) return email;
    return _isLoadingProfile ? 'Loading account...' : 'Signed in';
  }

  String? get _secondaryLabel {
    final name = _profile?.displayName?.trim();
    final email = _profile?.email?.trim();
    if (name != null &&
        name.isNotEmpty &&
        email != null &&
        email.isNotEmpty &&
        name != email) {
      return email;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppThemePalette.of(context);
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final secondary = _secondaryLabel;

    final menuButton = PopupMenuButton<_AccountMenuAction>(
      tooltip: 'Account menu',
      color: palette.elevatedSurface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        side: BorderSide(color: palette.border),
      ),
      onSelected: (action) {
        if (action == _AccountMenuAction.signOut) {
          unawaited(_confirmAndSignOut());
        }
      },
      itemBuilder: (context) => [
        PopupMenuItem<_AccountMenuAction>(
          enabled: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                _primaryLabel,
                style: textTheme.labelLarge?.copyWith(color: colors.onSurface),
              ),
              if (secondary != null) ...[
                const SizedBox(height: 2),
                Text(
                  secondary,
                  style: textTheme.bodySmall?.copyWith(
                    color: palette.textMuted,
                  ),
                ),
              ],
            ],
          ),
        ),
        const PopupMenuDivider(),
        PopupMenuItem<_AccountMenuAction>(
          value: _AccountMenuAction.signOut,
          child: Row(
            children: [
              Icon(Icons.logout_rounded, size: 18, color: colors.error),
              const SizedBox(width: 10),
              Text(
                'Sign out',
                style: textTheme.bodyMedium?.copyWith(color: colors.error),
              ),
            ],
          ),
        ),
      ],
      child: widget.compact
          ? const Padding(
              padding: EdgeInsets.all(8),
              child: Icon(Icons.account_circle_outlined, size: 22),
            )
          : Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: palette.navigationCardSurface,
                borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                border: Border.all(color: palette.navigationCardBorder),
              ),
              child: Row(
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: palette.navigationActiveSurface,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.person_outline_rounded,
                      size: 18,
                      color: palette.navigationActiveIcon,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          _primaryLabel,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: textTheme.labelMedium?.copyWith(
                            color: palette.navigationForeground,
                          ),
                        ),
                        if (secondary != null)
                          Text(
                            secondary,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: textTheme.bodySmall?.copyWith(
                              fontSize: 11.5,
                              color: palette.navigationCaptionForeground,
                            ),
                          ),
                      ],
                    ),
                  ),
                  Icon(
                    Icons.unfold_more_rounded,
                    size: 18,
                    color: palette.navigationMutedForeground,
                  ),
                ],
              ),
            ),
    );

    if (widget.compact) {
      return Semantics(button: true, label: 'Account menu', child: menuButton);
    }
    return menuButton;
  }
}

class _SignOutDialog extends StatefulWidget {
  const _SignOutDialog({required this.onSignOut});

  final SignOutHandler onSignOut;

  @override
  State<_SignOutDialog> createState() => _SignOutDialogState();
}

class _SignOutDialogState extends State<_SignOutDialog> {
  bool _isSigningOut = false;
  String? _errorMessage;

  Future<void> _handleSignOut() async {
    setState(() {
      _isSigningOut = true;
      _errorMessage = null;
    });
    try {
      final serverRevoked = await widget.onSignOut();
      if (!mounted) return;
      Navigator.of(context).pop(serverRevoked);
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _isSigningOut = false;
        _errorMessage = 'Could not sign out: $error';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return AlertDialog(
      title: Text('Sign out', style: textTheme.headlineSmall),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Are you sure you want to sign out of HandoverAI?',
            style: textTheme.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
          if (_errorMessage != null) ...[
            const SizedBox(height: AppSpacing.md),
            Text(
              _errorMessage!,
              style: textTheme.bodySmall?.copyWith(color: colors.error),
            ),
          ],
        ],
      ),
      actions: [
        TextButton(
          onPressed: _isSigningOut ? null : () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _isSigningOut ? null : _handleSignOut,
          child: _isSigningOut
              ? SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: colors.onPrimary,
                  ),
                )
              : const Text('Sign out'),
        ),
      ],
    );
  }
}
