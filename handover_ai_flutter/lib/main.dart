import 'dart:async';

// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'client.dart';
import 'screens/sign_in_screen.dart';
import 'state/handover_store.dart';
import 'theme/app_theme.dart';
import 'widgets/app_shell.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const HandoverAiApp());
}

class HandoverAiApp extends StatefulWidget {
  const HandoverAiApp({super.key, this.store});

  final HandoverStore? store;

  @override
  State<HandoverAiApp> createState() => _HandoverAiAppState();
}

class _HandoverAiAppState extends State<HandoverAiApp> {
  late final HandoverStore _store;
  late final bool _ownsStore;

  @override
  void initState() {
    super.initState();
    _ownsStore = widget.store == null;
    _store = widget.store ?? HandoverStore();
  }

  @override
  void dispose() {
    if (_ownsStore) {
      _store.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appShell = AppShell(store: _store);
    return MaterialApp(
      title: 'HandoverAI — Never Lose What Matters Between Shifts.',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: _ownsStore
          ? SignInScreen(
              onAuthenticated: () {
                unawaited(_store.refreshFromServer());
              },
              child: appShell,
            )
          : appShell,
    );
  }
}
