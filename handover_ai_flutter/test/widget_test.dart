// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:handover_ai/client.dart' as app_client;
import 'package:handover_ai_client/handover_ai_client.dart';
import 'package:handover_ai/main.dart';
import 'package:handover_ai/models/handover_models.dart';
import 'package:handover_ai/screens/sign_in_screen.dart';
import 'package:handover_ai/state/handover_store.dart';
import 'package:handover_ai/widgets/brand_mark.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

void main() {
  testWidgets(
    'sign-in success snackbar waits for the authenticated app scaffold',
    (tester) async {
      final testClient = Client('http://localhost:8080')
        ..authSessionManager = FlutterAuthSessionManager(
          storage: _InMemoryAuthStorage(),
        );
      app_client.client = testClient;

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
    await tester.pumpWidget(HandoverAiApp(store: store));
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
    await tester.pumpWidget(HandoverAiApp(store: store));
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
