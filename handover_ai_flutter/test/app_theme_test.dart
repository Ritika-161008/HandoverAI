import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:handover_ai/main.dart';
import 'package:handover_ai/state/app_theme_controller.dart';
import 'package:handover_ai/state/handover_store.dart';
import 'package:handover_ai/theme/app_theme.dart';

void main() {
  test('dark palette has depth and light theme foundation stays unchanged', () {
    final palette = AppThemePalette.dark;
    final lightPalette = AppThemePalette.light;

    expect(palette.pageBackground, const Color(0xFF171512));
    expect(palette.navigationSurface, const Color(0xFF1D1916));
    expect(palette.cardSurface, const Color(0xFF211C19));
    expect(palette.elevatedSurface, const Color(0xFF2B231F));
    expect(palette.inputSurface, const Color(0xFF29231F));
    expect(lightPalette.pageBackground, AppColors.warmIvory);
    expect(lightPalette.primaryAction, AppColors.burntTerracotta);
    expect(lightPalette.cardSurface, AppColors.softWhite);
    expect(lightPalette.navigationSurface, AppColors.deepEspresso);
  });

  test('saved dark theme is restored by a new controller', () async {
    final preferences = _MemoryThemePreferenceStore();
    final controller = AppThemeController(preferences: preferences);
    await controller.load();
    await controller.setThemeMode(ThemeMode.dark);

    final restoredController = AppThemeController(preferences: preferences);
    await restoredController.load();

    expect(restoredController.themeMode, ThemeMode.dark);

    controller.dispose();
    restoredController.dispose();
  });

  testWidgets('navigation control switches the app to dark theme', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final controller = AppThemeController(
      preferences: _MemoryThemePreferenceStore(),
    );
    await controller.load();
    final store = HandoverStore();
    addTearDown(controller.dispose);
    addTearDown(store.dispose);

    await tester.pumpWidget(
      HandoverAiApp(store: store, themeController: controller),
    );
    await tester.pumpAndSettle();

    expect(find.text('Dark appearance'), findsOneWidget);
    await tester.tap(find.text('Dark appearance'));
    await tester.pumpAndSettle();

    expect(controller.themeMode, ThemeMode.dark);
    expect(
      Theme.of(tester.element(find.text('Welcome back'))).brightness,
      Brightness.dark,
    );
  });
}

class _MemoryThemePreferenceStore implements ThemePreferenceStore {
  String? _savedMode;

  @override
  Future<String?> readThemeMode() async => _savedMode;

  @override
  Future<void> writeThemeMode(String mode) async {
    _savedMode = mode;
  }
}
