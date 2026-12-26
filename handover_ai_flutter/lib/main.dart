import 'dart:async';

// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import 'client.dart';
import 'screens/sign_in_screen.dart';
import 'state/app_theme_controller.dart';
import 'state/handover_store.dart';
import 'theme/app_theme.dart';
import 'widgets/account_menu.dart';
import 'widgets/app_shell.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  final themeController = AppThemeController();
  await themeController.load();
  runApp(HandoverAiApp(themeController: themeController));
}

class HandoverAiApp extends StatefulWidget {
  const HandoverAiApp({super.key, this.store, this.themeController});

  final HandoverStore? store;
  final AppThemeController? themeController;

  @override
  State<HandoverAiApp> createState() => _HandoverAiAppState();
}

class _HandoverAiAppState extends State<HandoverAiApp> {
  late final HandoverStore _store;
  late final bool _ownsStore;
  late final AppThemeController _themeController;
  late final bool _ownsThemeController;

  @override
  void initState() {
    super.initState();
    _ownsStore = widget.store == null;
    _store = widget.store ?? HandoverStore();
    _ownsThemeController = widget.themeController == null;
    _themeController = widget.themeController ?? AppThemeController();
    if (_ownsThemeController) {
      unawaited(_themeController.load());
    }
  }

  @override
  void dispose() {
    if (_ownsStore) {
      _store.dispose();
    }
    if (_ownsThemeController) {
      _themeController.dispose();
    }
    super.dispose();
  }

  Future<AccountProfile?> _loadAccountProfile() async {
    if (!client.auth.isAuthenticated) return null;
    final profile = await client.modules.serverpod_auth_core.userProfileInfo
        .get();
    final name = profile.fullName?.trim();
    final userName = profile.userName?.trim();
    final email = profile.email?.trim();
    final displayName = (name != null && name.isNotEmpty)
        ? name
        : (userName != null && userName.isNotEmpty ? userName : null);
    final resolvedEmail = (email != null && email.isNotEmpty) ? email : null;
    if (displayName == null && resolvedEmail == null) return null;
    return AccountProfile(displayName: displayName, email: resolvedEmail);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _themeController,
      builder: (context, _) {
        final appShell = AppShell(
          store: _store,
          themeController: _themeController,
          loadProfile: _ownsStore ? _loadAccountProfile : null,
          onSignOut: _ownsStore ? () => client.auth.signOutDevice() : null,
        );
        return MaterialApp(
          title: 'HandoverAI — Never Lose What Matters Between Shifts.',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: _themeController.themeMode,
          home: _ownsStore
              ? SignInScreen(
                  onAuthenticated: () {
                    unawaited(_store.refreshFromServer());
                  },
                  onSignedOut: _store.clearSessionData,
                  child: appShell,
                )
              : appShell,
        );
      },
    );
  }
}
