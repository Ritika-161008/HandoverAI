// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../client.dart';

class SignInScreen extends StatefulWidget {
  final Widget child;
  final VoidCallback? onAuthenticated;

  const SignInScreen({
    super.key,
    required this.child,
    this.onAuthenticated,
  });

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  bool _isSignedIn = false;
  bool _didNotifyAuthenticated = false;
  bool _shouldShowSuccessSnackbar = false;
  bool _successSnackbarScheduled = false;
  bool _didShowSuccessSnackbar = false;

  @override
  void initState() {
    super.initState();
    client.auth.authInfoListenable.addListener(_updateSignedInState);
    _isSignedIn = client.auth.isAuthenticated;
    if (_isSignedIn) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _notifyAuthenticated();
      });
    }
  }

  @override
  void dispose() {
    client.auth.authInfoListenable.removeListener(_updateSignedInState);
    super.dispose();
  }

  void _updateSignedInState() {
    final isSignedIn = client.auth.isAuthenticated;
    if (_isSignedIn != isSignedIn) {
      setState(() {
        _isSignedIn = isSignedIn;
      });
    }
    if (isSignedIn) {
      _notifyAuthenticated();
      _showSuccessSnackbarAfterDestinationBuild();
    }
  }

  void _notifyAuthenticated() {
    if (_didNotifyAuthenticated) return;
    _didNotifyAuthenticated = true;
    widget.onAuthenticated?.call();
  }

  void _onSignInAuthenticated() {
    _shouldShowSuccessSnackbar = true;
    _showSuccessSnackbarAfterDestinationBuild();
  }

  void _showSuccessSnackbarAfterDestinationBuild() {
    if (!_shouldShowSuccessSnackbar ||
        !_isSignedIn ||
        _successSnackbarScheduled ||
        _didShowSuccessSnackbar) {
      return;
    }

    _successSnackbarScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _successSnackbarScheduled = false;
      if (!mounted || !_isSignedIn || !_shouldShowSuccessSnackbar) return;

      _shouldShowSuccessSnackbar = false;
      _didShowSuccessSnackbar = true;
      final colors = Theme.of(context).colorScheme;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'User authenticated.',
            style: TextStyle(color: colors.onPrimaryContainer),
          ),
          backgroundColor: colors.primaryContainer,
          duration: const Duration(seconds: 5),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return _isSignedIn
        ? widget.child
        : Center(
            child: SignInWidget(
              client: client,
              onAuthenticated: _onSignInAuthenticated,
              onError: (error) {
                context.showSnackBar(
                  message: 'Authentication failed: $error',
                  backgroundColor: colors.errorContainer,
                  foregroundColor: colors.onErrorContainer,
                );
              },
            ),
          );
  }
}

extension on BuildContext {
  void showSnackBar({
    required String message,
    required Color backgroundColor,
    required Color foregroundColor,
  }) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Text(message, style: TextStyle(color: foregroundColor)),
        backgroundColor: backgroundColor,
        duration: const Duration(seconds: 5),
      ),
    );
  }
}
