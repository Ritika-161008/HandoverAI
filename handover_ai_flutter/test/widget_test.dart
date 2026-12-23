// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:handover_ai/main.dart';
import 'package:handover_ai/models/handover_models.dart';
import 'package:handover_ai/state/handover_store.dart';
import 'package:handover_ai/widgets/brand_mark.dart';

void main() {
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

    // Open Create Handover tab
    await tester.tap(find.text('Create Handover').first);
    await tester.pumpAndSettle();
    expect(find.text('Generate Report'), findsOneWidget);

    // Open Tasks tab
    await tester.tap(find.text('Tasks').first);
    await tester.pumpAndSettle();
    expect(find.text('Add task'), findsOneWidget);

    // Open History tab
    await tester.tap(find.text('History').first);
    await tester.pumpAndSettle();
    expect(find.text('Open report'), findsWidgets);

    // Open first report
    await tester.tap(find.text('Open report').first);
    await tester.pumpAndSettle();
    expect(find.text('Approve'), findsOneWidget);
    expect(find.text('Edit'), findsOneWidget);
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

    await tester.tap(find.text('Tasks').last);
    await tester.pumpAndSettle();
    expect(find.text('Add task'), findsOneWidget);

    await tester.tap(find.text('History').last);
    await tester.pumpAndSettle();
    expect(find.text('Open report'), findsWidgets);

    await tester.tap(find.text('Open report').first);
    await tester.pumpAndSettle();
    expect(find.text('Approve'), findsOneWidget);
    expect(find.text('Edit'), findsOneWidget);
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
    expect(store.tasks.length, beforeTasks + 1);
  });
}
