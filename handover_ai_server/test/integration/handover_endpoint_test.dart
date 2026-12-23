import 'package:handover_ai_server/src/generated/protocol.dart' as protocol;
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given Handover endpoint', (sessionBuilder, endpoints) {
    test('requires an authenticated user', () async {
      await expectLater(
        endpoints.handover.getHandovers(sessionBuilder),
        throwsA(isA<ServerpodUnauthenticatedException>()),
      );
    });

    test(
      'saves reports and tasks for their owner and persists status edits',
      () async {
        final owner = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            '11111111-1111-4111-8111-111111111111',
            const {},
          ),
        );
        final otherUser = sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            '22222222-2222-4222-8222-222222222222',
            const {},
          ),
        );
        const sourceText =
            'Done: Cleaned the bar\n'
            'Risk: Refrigerator temperature is rising\n'
            'Task: Check the seal';

        final saved = await endpoints.handover.approveHandover(
          owner,
          protocol.HandoverSubmission(
            employeeName: 'Jordan Lee',
            shiftName: 'Morning → Afternoon',
            handoverDate: DateTime(2026, 12, 24, 8),
            sourceText: sourceText,
            summary: 'The bar is clean; check the refrigerator and seal.',
            completedItems: const ['Cleaned the bar'],
            nextShiftInstructions: const ['Check the seal'],
            priority: 'high',
            tasks: [
              protocol.HandoverTaskInput(
                title: 'Check the seal',
                description: 'Check the seal',
                priority: 'medium',
                status: 'pending',
                category: 'equipment',
                sourceQuote: 'Task: Check the seal',
              ),
            ],
            risks: [
              protocol.HandoverRiskInput(
                description: 'Refrigerator temperature is rising',
                severity: 'high',
                sourceQuote: 'Risk: Refrigerator temperature is rising',
              ),
            ],
          ),
        );
        final handoverId = saved.handover.id!;
        final taskId = saved.tasks.single.id!;

        expect(saved.handover.status, 'approved');
        expect(saved.handover.sourceText, sourceText);
        expect(saved.handover.employeeName, 'Jordan Lee');
        expect(saved.handover.priority, 'high');
        expect(saved.tasks.single.handoverId, handoverId);
        expect(saved.tasks.single.sourceQuote, 'Task: Check the seal');
        expect(saved.tasks.single.assignedTo, isNull);
        expect(saved.tasks.single.dueAt, isNull);
        expect(
          saved.risks.single.sourceQuote,
          'Risk: Refrigerator temperature is rising',
        );

        await endpoints.handover.updateTaskStatus(owner, taskId, 'completed');

        final ownRecords = await endpoints.handover.getHandoverRecords(owner);
        final otherRecords = await endpoints.handover.getHandoverRecords(
          otherUser,
        );
        final ownTasks = await endpoints.handover.getTasks(owner);
        final otherTasks = await endpoints.handover.getTasks(otherUser);

        expect(ownRecords, hasLength(1));
        expect(ownRecords.single.handover.sourceText, sourceText);
        expect(
          ownRecords.single.handover.completedItemsJson,
          '["Cleaned the bar"]',
        );
        expect(
          ownRecords.single.handover.risksJson,
          '["Refrigerator temperature is rising"]',
        );
        expect(
          ownRecords.single.handover.nextShiftInstructionsJson,
          '["Check the seal"]',
        );
        expect(ownRecords.single.tasks.single.status, 'completed');
        expect(ownRecords.single.risks.single.handoverId, handoverId);
        expect(ownTasks.single.status, 'completed');
        expect(otherRecords, isEmpty);
        expect(otherTasks, isEmpty);
      },
    );
  });
}
