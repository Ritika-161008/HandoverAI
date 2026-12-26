// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:handover_ai/client.dart' as app_client;
import 'package:handover_ai_client/handover_ai_client.dart';
import 'package:handover_ai/main.dart';
import 'package:handover_ai/models/handover_models.dart';
import 'package:handover_ai/screens/sign_in_screen.dart';
import 'package:handover_ai/state/app_theme_controller.dart';
import 'package:handover_ai/state/handover_store.dart';
import 'package:handover_ai/widgets/account_menu.dart';
import 'package:handover_ai/widgets/app_shell.dart';
import 'package:handover_ai/widgets/brand_mark.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

void main() {
  late final Client testClient;

  setUpAll(() {
    testClient = Client('http://localhost:8080')
      ..authSessionManager = FlutterAuthSessionManager(
        storage: _InMemoryAuthStorage(),
      );
    app_client.client = testClient;
  });

  testWidgets(
    'sign-in success snackbar waits for the authenticated app scaffold',
    (tester) async {
      await testClient.auth.updateSignedInUser(null);

      await tester.pumpWidget(
        const MaterialApp(
          home: SignInScreen(
            child: Scaffold(body: Text('Authenticated destination')),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final signInWidget = tester.widget<SignInWidget>(
        find.byType(SignInWidget),
      );
      signInWidget.onAuthenticated!();
      await tester.pump();

      expect(find.text('User authenticated.'), findsNothing);
      expect(find.byType(SignInWidget), findsOneWidget);

      await testClient.auth.updateSignedInUser(
        AuthSuccess(
          authStrategy: 'jwt',
          token: 'test-token',
          authUserId: UuidValue.fromString(
            '00000000-0000-4000-8000-000000000001',
          ),
          scopeNames: {},
        ),
      );
      await tester.pump();

      expect(find.text('Authenticated destination'), findsOneWidget);
      await tester.pump();
      expect(find.text('User authenticated.'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('HandoverAI navigates across main MVP views', (tester) async {
    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final store = HandoverStore();
    final themeController = AppThemeController(
      preferences: _MemoryThemePreferenceStore(),
    );
    addTearDown(themeController.dispose);
    await tester.pumpWidget(
      HandoverAiApp(store: store, themeController: themeController),
    );
    await tester.pumpAndSettle();

    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.text('Create Handover'), findsWidgets);
    expect(find.byType(BrandMark), findsOneWidget);
    expect(find.byType(ContinuousLoopMark), findsWidgets);

    // Create a local draft without attempting to approve it.
    await tester.tap(find.text('Create Handover').first);
    await tester.pumpAndSettle();
    expect(find.text('Generate Report'), findsOneWidget);
    await tester.ensureVisible(find.text('Load sample notes'));
    await tester.tap(find.text('Load sample notes'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Generate Report'));
    await tester.tap(find.text('Generate Report'));
    await tester.pumpAndSettle();
    expect(find.text('Approve'), findsOneWidget);
    expect(find.text('Edit'), findsOneWidget);

    // Open Tasks tab
    await tester.tap(find.text('Back to Create Handover'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Tasks').first);
    await tester.pumpAndSettle();
    expect(find.text('Add task'), findsOneWidget);

    // Open History tab
    await tester.tap(find.text('History').first);
    await tester.pumpAndSettle();
    expect(find.text('No handovers found'), findsOneWidget);
  });

  testWidgets('HandoverAI renders cleanly on mobile viewport', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final store = HandoverStore();
    final themeController = AppThemeController(
      preferences: _MemoryThemePreferenceStore(),
    );
    addTearDown(themeController.dispose);
    await tester.pumpWidget(
      HandoverAiApp(store: store, themeController: themeController),
    );
    await tester.pumpAndSettle();

    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.byType(BrandMark), findsOneWidget);
    expect(find.byType(ContinuousLoopMark), findsWidgets);

    await tester.tap(find.text('Create').last);
    await tester.pumpAndSettle();
    expect(find.text('Generate Report'), findsOneWidget);
    await tester.ensureVisible(find.text('Load sample notes'));
    await tester.tap(find.text('Load sample notes'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Generate Report'));
    await tester.tap(find.text('Generate Report'));
    await tester.pumpAndSettle();
    expect(find.text('Approve'), findsOneWidget);

    await tester.tap(find.text('Back to Create Handover'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Tasks').last);
    await tester.pumpAndSettle();
    expect(find.text('Add task'), findsOneWidget);

    await tester.tap(find.text('History').last);
    await tester.pumpAndSettle();
    expect(find.text('No handovers found'), findsOneWidget);
  });

  test('createReportFromNotes groups prefixed lines deterministically', () {
    final store = HandoverStore();
    final beforeTasks = store.tasks.length;
    final report = store.createReportFromNotes(
      employeeName: 'Jordan Lee',
      outgoingShift: ShiftType.morning,
      incomingShift: ShiftType.afternoon,
      date: DateTime(2026, 12, 24),
      rawNotes:
          'Done: Cleaned steam wands\n'
          'Risk: Oat milk down to 2 cartons\n'
          'Next: Check patio tables\n'
          'Order extra cups before tomorrow',
    );

    expect(report.completedItems, ['Cleaned steam wands']);
    expect(report.risksAndNotes, ['Oat milk down to 2 cartons']);
    expect(report.nextShiftInstructions, ['Check patio tables']);
    expect(report.rawNotes, contains('Order extra cups before tomorrow'));
    expect(store.tasks.length, beforeTasks + 1);
    expect(
      store.tasks.single.sourceQuote,
      'Order extra cups before tomorrow',
    );
    expect(store.reports.single.isLocalDraft, isTrue);
  });

  test('parser recognizes status labels and preserves original quotes', () {
    final store = HandoverStore();
    final report = store.createReportFromNotes(
      employeeName: 'Jordan Lee',
      outgoingShift: ShiftType.morning,
      incomingShift: ShiftType.afternoon,
      date: DateTime(2026, 12, 24),
      rawNotes:
          '- [x] Refilled sanitizer stations\n'
          'Warning: Fridge temperature is rising\n'
          'Reminder: Check the walk-in before closing\n'
          'Please count remaining cups',
    );

    expect(report.completedItems, ['Refilled sanitizer stations']);
    expect(report.risksAndNotes, ['Fridge temperature is rising']);
    expect(report.nextShiftInstructions, ['Check the walk-in before closing']);
    expect(store.tasks.single.title, 'Please count remaining cups');
    expect(store.tasks.single.sourceQuote, 'Please count remaining cups');
  });

  test('parser ignores empty labeled notes', () {
    final store = HandoverStore();
    final report = store.createReportFromNotes(
      employeeName: 'Jordan Lee',
      outgoingShift: ShiftType.morning,
      incomingShift: ShiftType.afternoon,
      date: DateTime(2026, 12, 24),
      rawNotes: 'Done:\nRisk:\nNext:\n[ ]',
    );

    expect(report.completedItems, isEmpty);
    expect(report.risksAndNotes, isEmpty);
    expect(report.nextShiftInstructions, isEmpty);
    expect(store.tasks, isEmpty);
  });

  testWidgets(
    'sign-out confirmation clears session data, returns to SignInWidget, and refreshes on next login',
    (tester) async {
      await testClient.auth.updateSignedInUser(null);
      tester.view.physicalSize = const Size(1280, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final store = HandoverStore();
      store.createReportFromNotes(
        employeeName: 'Jordan Lee',
        outgoingShift: ShiftType.morning,
        incomingShift: ShiftType.afternoon,
        date: DateTime(2026, 12, 24),
        rawNotes: 'Order extra milk',
      );
      final themeController = AppThemeController(
        preferences: _MemoryThemePreferenceStore(),
      );
      addTearDown(themeController.dispose);

      var authCount = 0;

      await testClient.auth.updateSignedInUser(
        AuthSuccess(
          authStrategy: 'jwt',
          token: 'test-token',
          authUserId: UuidValue.fromString(
            '00000000-0000-4000-8000-000000000001',
          ),
          scopeNames: {},
        ),
      );

      await tester.pumpWidget(
        MaterialApp(
          home: SignInScreen(
            onAuthenticated: () => authCount++,
            onSignedOut: store.clearSessionData,
            child: AppShell(
              store: store,
              themeController: themeController,
              loadProfile: () async => const AccountProfile(
                email: 'barista@dailybrew.test',
              ),
              onSignOut: () async {
                await testClient.auth.updateSignedInUser(null);
                return true;
              },
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(authCount, 1);
      expect(find.text('barista@dailybrew.test'), findsOneWidget);

      await tester.tap(find.text('barista@dailybrew.test'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Sign out'));
      await tester.pumpAndSettle();

      expect(
        find.text('Are you sure you want to sign out of HandoverAI?'),
        findsOneWidget,
      );

      await tester.tap(find.widgetWithText(FilledButton, 'Sign out'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      expect(store.reports, isEmpty);
      expect(store.tasks, isEmpty);
      expect(find.byType(SignInWidget), findsOneWidget);
      expect(find.text('Signed out.'), findsOneWidget);

      await testClient.auth.updateSignedInUser(
        AuthSuccess(
          authStrategy: 'jwt',
          token: 'test-token-2',
          authUserId: UuidValue.fromString(
            '00000000-0000-4000-8000-000000000002',
          ),
          scopeNames: {},
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      expect(authCount, 2);
      expect(find.text('Welcome back'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'report shows all sections, source quotes, Not specified labels, and local draft distinction',
    (tester) async {
      tester.view.physicalSize = const Size(1280, 960);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final store = HandoverStore();
      final report = store.createReportFromNotes(
        employeeName: 'Maya Patel',
        outgoingShift: ShiftType.morning,
        incomingShift: ShiftType.afternoon,
        date: DateTime(2026, 12, 26),
        rawNotes:
            'Done: Cleaned espresso machine\n'
            'Risk: Oat milk down to 2 cartons\n'
            'Order extra oat milk\n'
            'Next: Check pastry case at 3 PM',
      );
      expect(
        report.riskSourceQuotes['Oat milk down to 2 cartons'],
        'Risk: Oat milk down to 2 cartons',
      );

      final themeController = AppThemeController(
        preferences: _MemoryThemePreferenceStore(),
      );
      addTearDown(themeController.dispose);

      await tester.pumpWidget(
        HandoverAiApp(store: store, themeController: themeController),
      );
      await tester.pumpAndSettle();

      // Dashboard distinguishes local draft from approved handovers and
      // excludes local drafts from approved count & latest shift label.
      expect(find.text('Local draft'), findsOneWidget);
      expect(find.text('Latest: No shifts logged yet'), findsOneWidget);
      expect(find.text('0'), findsOneWidget);
      expect(find.text('Owner: Not specified'), findsOneWidget);
      expect(find.text('Deadline: Not specified'), findsOneWidget);

      // Open the draft report from Dashboard.
      await tester.tap(find.text('Morning → Afternoon').first);
      await tester.pumpAndSettle();

      expect(find.text('Summary'), findsOneWidget);
      expect(find.text('Completed work'), findsOneWidget);
      expect(find.text('Pending tasks'), findsOneWidget);
      expect(find.text('Risks and issues'), findsOneWidget);
      expect(find.text('Next-shift instructions'), findsOneWidget);
      expect(find.text('High priority'), findsWidgets);
      expect(find.text('Local draft'), findsOneWidget);
      expect(
        find.text('Source: “Risk: Oat milk down to 2 cartons”'),
        findsOneWidget,
      );
      expect(find.text('Source: “Order extra oat milk”'), findsOneWidget);
      expect(find.text('Owner: Not specified'), findsOneWidget);
      expect(find.text('Deadline: Not specified'), findsOneWidget);

      // Edit dialog saves changes locally for draft.
      await tester.tap(find.text('Edit'));
      await tester.pumpAndSettle();
      expect(find.text('Completed work (one per line)'), findsOneWidget);
      expect(find.text('Risks and issues (one per line)'), findsOneWidget);
      await tester.tap(find.text('Save changes'));
      await tester.pumpAndSettle();
      expect(find.text('Report changes saved.'), findsOneWidget);
    },
  );

  testWidgets(
    'tasks screen filter dropdown resets on clear and status dropdown updates with task status',
    (tester) async {
      tester.view.physicalSize = const Size(1280, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final store = HandoverStore();
      store.createReportFromNotes(
        employeeName: 'Jordan Lee',
        outgoingShift: ShiftType.morning,
        incomingShift: ShiftType.afternoon,
        date: DateTime(2026, 12, 26),
        rawNotes: 'Order extra oat milk',
      );
      final themeController = AppThemeController(
        preferences: _MemoryThemePreferenceStore(),
      );
      addTearDown(themeController.dispose);

      await tester.pumpWidget(
        HandoverAiApp(store: store, themeController: themeController),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Tasks').first);
      await tester.pumpAndSettle();

      // Filter by High priority so no tasks match, then clear filters.
      await tester.tap(find.text('All priorities'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('High priority').last);
      await tester.pumpAndSettle();

      expect(find.text('No matching tasks'), findsOneWidget);
      await tester.tap(find.text('Clear filters'));
      await tester.pumpAndSettle();

      expect(find.text('All priorities'), findsOneWidget);
      expect(find.text('Order extra oat milk'), findsOneWidget);

      // Update task status from store and verify dropdown reflects new status.
      await store.updateTaskStatus(store.tasks.single.id, TaskStatus.completed);
      await tester.pumpAndSettle();
      expect(find.text('Completed'), findsWidgets);
      expect(tester.takeException(), isNull);
    },
  );
}

class _InMemoryAuthStorage implements ClientAuthSuccessStorage {
  AuthSuccess? _authInfo;

  @override
  Future<AuthSuccess?> get() async => _authInfo;

  @override
  Future<void> set(AuthSuccess? data) async {
    _authInfo = data;
  }
}

class _MemoryThemePreferenceStore implements ThemePreferenceStore {
  @override
  Future<String?> readThemeMode() async => null;

  @override
  Future<void> writeThemeMode(String mode) async {}
}
