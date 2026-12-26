import 'dart:async';

// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../models/handover_models.dart';
import '../state/handover_store.dart';
import '../theme/app_theme.dart';
import '../widgets/brand_mark.dart';
import '../widgets/common_widgets.dart';

class HandoverReportScreen extends StatelessWidget {
  const HandoverReportScreen({
    super.key,
    required this.store,
    required this.report,
    required this.backLabel,
    required this.onBack,
    required this.onOpenTasks,
  });

  final HandoverStore store;
  final HandoverReport report;
  final String backLabel;
  final VoidCallback onBack;
  final VoidCallback onOpenTasks;

  Future<void> _openEditDialog(BuildContext context) async {
    final saved = await showDialog<bool>(
      context: context,
      builder: (context) => _EditReportDialog(store: store, report: report),
    );
    if (saved == true && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Report changes saved.'),
        ),
      );
    }
  }

  Future<void> _approveReport(BuildContext context) async {
    try {
      await store.approveReport(report.id);

      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Handover saved successfully!'),
        ),
      );
    } catch (error) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Could not save handover: $error'),
        ),
      );
    }
  }

  Future<void> _updateTaskStatus(
    BuildContext context,
    String taskId,
    TaskStatus status,
  ) async {
    try {
      await store.updateTaskStatus(taskId, status);
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Task marked as ${status.label}.')),
      );
    } catch (error) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not update task status: $error')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final palette = AppThemePalette.of(context);
    final textTheme = Theme.of(context).textTheme;
    final linkedTasks = store.tasksForReport(report.id);
    final isWide = MediaQuery.sizeOf(context).width >= 680;
    final isApproved = report.status == ReportStatus.approved;

    return ResponsivePageBody(
      maxWidth: 860,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton.icon(
              onPressed: onBack,
              icon: const Icon(Icons.arrow_back_rounded, size: 18),
              label: Text(backLabel),
              style: TextButton.styleFrom(
                foregroundColor: colors.onSurfaceVariant,
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          SurfaceCard(
            padding: EdgeInsets.all(isWide ? 28 : 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    ReportStatusBadge(status: report.status),
                    PriorityBadge(priority: report.priority),
                    if (report.isLocalDraft)
                      PillBadge(
                        label: 'Local draft',
                        backgroundColor: palette.terracottaTint,
                        foregroundColor: colors.onSurface,
                      ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                Row(
                  children: [
                    const ContinuousLoopMark(size: 22),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        report.shiftTransitionLabel,
                        style: isWide
                            ? textTheme.headlineLarge
                            : textTheme.headlineMedium,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  '${HandoverStore.restaurantName} · Prepared by '
                  '${report.employeeName.trim().isEmpty ? 'Not specified' : report.employeeName}'
                  ' · ${formatShortDate(report.date)}',
                  style: textTheme.bodyMedium?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                Wrap(
                  spacing: 12,
                  runSpacing: 10,
                  children: [
                    FilledButton.icon(
                      onPressed: () => _openEditDialog(context),
                      style: AppButtonStyles.secondary(context),
                      icon: const Icon(Icons.edit_outlined, size: 18),
                      label: const Text('Edit'),
                    ),
                    if (isApproved)
                      OutlinedButton.icon(
                        onPressed: null,
                        icon: Icon(
                          Icons.check_circle_rounded,
                          size: 18,
                          color: colors.secondary,
                        ),
                        label: const Text('Approved'),
                        style: OutlinedButton.styleFrom(
                          disabledForegroundColor: colors.secondary,
                          backgroundColor: palette.sageTint,
                          side: BorderSide(color: palette.infoBorder),
                        ),
                      )
                    else
                      FilledButton.icon(
                        onPressed: store.isSavingReport(report.id)
                            ? null
                            : () => _approveReport(context),
                        icon: store.isSavingReport(report.id)
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Icon(Icons.check_rounded, size: 18),
                        label: Text(
                          store.isSavingReport(report.id)
                              ? 'Saving...'
                              : 'Approve',
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
          if (report.isLocalDraft) ...[
            const SizedBox(height: AppSpacing.md),
            const PreviewNoticeBanner(
              message:
                  'This draft was organized locally from your shift notes. '
                  'Approving it saves the report and its extracted items to Serverpod.',
            ),
          ],
          const SizedBox(height: AppSpacing.lg),
          _ReportSectionCard(
            title: 'Summary',
            icon: Icons.notes_rounded,
            child: Text(
              report.summary.trim().isEmpty ? 'Not specified' : report.summary,
              style: textTheme.bodyLarge?.copyWith(
                color: report.summary.trim().isEmpty
                    ? palette.textMuted
                    : colors.onSurface,
                height: 1.6,
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          _ReportSectionCard(
            title: 'Completed work',
            icon: Icons.check_circle_outline_rounded,
            iconColor: colors.secondary,
            child: report.completedItems.isEmpty
                ? Text(
                    'Not specified — no completed work listed.',
                    style: textTheme.bodyMedium?.copyWith(
                      color: palette.textMuted,
                    ),
                  )
                : _BulletedList(
                    items: report.completedItems,
                    bulletIcon: Icons.check_rounded,
                    bulletColor: colors.secondary,
                    bulletBg: palette.sageTint,
                  ),
          ),
          const SizedBox(height: AppSpacing.md),
          _ReportSectionCard(
            title: 'Pending tasks',
            icon: Icons.checklist_rounded,
            iconColor: colors.primary,
            action: TextButton(
              onPressed: onOpenTasks,
              child: const Text('Open Tasks'),
            ),
            child: linkedTasks.isEmpty
                ? Text(
                    'Not specified — no pending tasks attached to this handover.',
                    style: textTheme.bodyMedium?.copyWith(
                      color: palette.textMuted,
                    ),
                  )
                : Column(
                    children: [
                      for (var i = 0; i < linkedTasks.length; i++) ...[
                        _ReportTaskRow(
                          key: ValueKey('report-task-${linkedTasks[i].id}'),
                          task: linkedTasks[i],
                          isUpdating: store.isUpdatingTask(linkedTasks[i].id),
                          onStatusChanged: (status) {
                            unawaited(
                              _updateTaskStatus(
                                context,
                                linkedTasks[i].id,
                                status,
                              ),
                            );
                          },
                        ),
                        if (i < linkedTasks.length - 1)
                          const Divider(height: 22),
                      ],
                    ],
                  ),
          ),
          const SizedBox(height: AppSpacing.md),
          _ReportSectionCard(
            title: 'Risks and issues',
            icon: Icons.priority_high_rounded,
            iconColor: colors.error,
            borderColor: report.risksAndNotes.isNotEmpty
                ? colors.error.withValues(alpha: 0.45)
                : palette.border,
            child: report.risksAndNotes.isEmpty
                ? Text(
                    'Not specified — no risks or issues flagged.',
                    style: textTheme.bodyMedium?.copyWith(
                      color: palette.textMuted,
                    ),
                  )
                : _BulletedList(
                    items: report.risksAndNotes,
                    sourceQuotes: report.riskSourceQuotes,
                    bulletIcon: Icons.priority_high_rounded,
                    bulletColor: colors.error,
                    bulletBg: palette.darkClayTint,
                  ),
          ),
          const SizedBox(height: AppSpacing.md),
          _ReportSectionCard(
            title: 'Next-shift instructions',
            icon: Icons.arrow_forward_rounded,
            iconColor: colors.primary,
            child: report.nextShiftInstructions.isEmpty
                ? Text(
                    'Not specified — no special instructions for the incoming shift.',
                    style: textTheme.bodyMedium?.copyWith(
                      color: palette.textMuted,
                    ),
                  )
                : _BulletedList(
                    items: report.nextShiftInstructions,
                    bulletIcon: Icons.arrow_forward_rounded,
                    bulletColor: colors.primary,
                    bulletBg: palette.terracottaTint,
                  ),
          ),
        ],
      ),
    );
  }
}

class _ReportSectionCard extends StatelessWidget {
  const _ReportSectionCard({
    required this.title,
    required this.icon,
    required this.child,
    this.iconColor,
    this.borderColor,
    this.action,
  });

  final String title;
  final IconData icon;
  final Color? iconColor;
  final Color? borderColor;
  final Widget? action;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return SurfaceCard(
      borderColor: borderColor,
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 19, color: iconColor ?? colors.onSurfaceVariant),
              const SizedBox(width: 9),
              Expanded(
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
              ?action,
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          child,
        ],
      ),
    );
  }
}

class _BulletedList extends StatelessWidget {
  const _BulletedList({
    required this.items,
    required this.bulletIcon,
    required this.bulletColor,
    required this.bulletBg,
    this.sourceQuotes = const {},
  });

  final List<String> items;
  final IconData bulletIcon;
  final Color bulletColor;
  final Color bulletBg;
  final Map<String, String> sourceQuotes;

  @override
  Widget build(BuildContext context) {
    final palette = AppThemePalette.of(context);
    final textTheme = Theme.of(context).textTheme;

    return Column(
      children: [
        for (var i = 0; i < items.length; i++) ...[
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 22,
                height: 22,
                margin: const EdgeInsets.only(top: 1),
                decoration: BoxDecoration(
                  color: bulletBg,
                  shape: BoxShape.circle,
                ),
                child: Icon(bulletIcon, size: 13, color: bulletColor),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      items[i],
                      style: textTheme.bodyMedium?.copyWith(height: 1.55),
                    ),
                    if ((sourceQuotes[items[i]] ?? '').isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(
                        'Source: “${sourceQuotes[items[i]]}”',
                        style: textTheme.bodySmall?.copyWith(
                          color: palette.textMuted,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
          if (i < items.length - 1) const SizedBox(height: 12),
        ],
      ],
    );
  }
}

class _ReportTaskRow extends StatelessWidget {
  const _ReportTaskRow({
    super.key,
    required this.task,
    required this.isUpdating,
    required this.onStatusChanged,
  });

  final HandoverTask task;
  final bool isUpdating;
  final ValueChanged<TaskStatus> onStatusChanged;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final palette = AppThemePalette.of(context);
    final textTheme = Theme.of(context).textTheme;
    final isDone = task.status == TaskStatus.completed;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                task.title,
                style: textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                  decoration: isDone ? TextDecoration.lineThrough : null,
                  color: isDone ? palette.textMuted : colors.onSurface,
                ),
              ),
              if (task.sourceQuote.isNotEmpty) ...[
                const SizedBox(height: 4),
                Text(
                  'Source: “${task.sourceQuote}”',
                  style: textTheme.bodySmall?.copyWith(
                    color: palette.textMuted,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
              const SizedBox(height: 6),
              Wrap(
                spacing: 8,
                runSpacing: 6,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  PriorityBadge(priority: task.priority),
                  CategoryBadge(category: task.category),
                  Text(
                    'Owner: ${task.assignedTo.isEmpty ? 'Not specified' : task.assignedTo}',
                    style: textTheme.bodySmall?.copyWith(
                      color: palette.textMuted,
                    ),
                  ),
                  Text(
                    'Deadline: ${task.dueLabel.isEmpty ? 'Not specified' : task.dueLabel}',
                    style: textTheme.bodySmall?.copyWith(
                      color: palette.textMuted,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        if (isUpdating)
          const Padding(
            padding: EdgeInsets.all(8),
            child: SizedBox(
              width: 18,
              height: 18,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          )
        else
          PopupMenuButton<TaskStatus>(
            tooltip: 'Update task status',
            initialValue: task.status,
            color: palette.elevatedSurface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
              side: BorderSide(color: palette.border),
            ),
            onSelected: onStatusChanged,
            itemBuilder: (context) => [
              for (final status in TaskStatus.values)
                PopupMenuItem(
                  value: status,
                  child: Text(status.label),
                ),
            ],
            child: TaskStatusBadge(status: task.status),
          ),
      ],
    );
  }
}

class _EditReportDialog extends StatefulWidget {
  const _EditReportDialog({required this.store, required this.report});

  final HandoverStore store;
  final HandoverReport report;

  @override
  State<_EditReportDialog> createState() => _EditReportDialogState();
}

class _EditReportDialogState extends State<_EditReportDialog> {
  late final TextEditingController _summaryController;
  late final TextEditingController _completedController;
  late final TextEditingController _risksController;
  late final TextEditingController _nextController;
  late TaskPriority _priority;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _summaryController = TextEditingController(text: widget.report.summary);
    _completedController = TextEditingController(
      text: widget.report.completedItems.join('\n'),
    );
    _risksController = TextEditingController(
      text: widget.report.risksAndNotes.join('\n'),
    );
    _nextController = TextEditingController(
      text: widget.report.nextShiftInstructions.join('\n'),
    );
    _priority = widget.report.priority;
  }

  @override
  void dispose() {
    _summaryController.dispose();
    _completedController.dispose();
    _risksController.dispose();
    _nextController.dispose();
    super.dispose();
  }

  List<String> _splitLines(String text) => text
      .split('\n')
      .map((line) => line.trim())
      .where((line) => line.isNotEmpty)
      .toList();

  Future<void> _save() async {
    if (_isSaving) return;
    setState(() => _isSaving = true);
    try {
      await widget.store.updateReport(
        id: widget.report.id,
        summary: _summaryController.text,
        completedItems: _splitLines(_completedController.text),
        risksAndNotes: _splitLines(_risksController.text),
        nextShiftInstructions: _splitLines(_nextController.text),
        priority: _priority,
      );
      if (mounted) Navigator.of(context).pop(true);
    } catch (error) {
      if (!mounted) return;
      setState(() => _isSaving = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not save report changes: $error')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppThemePalette.of(context);
    final textTheme = Theme.of(context).textTheme;

    return AlertDialog(
      title: Text('Edit handover report', style: textTheme.headlineSmall),
      content: SizedBox(
        width: 520,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Overall priority', style: textTheme.labelMedium),
              const SizedBox(height: 8),
              DropdownButtonFormField<TaskPriority>(
                initialValue: _priority,
                dropdownColor: palette.elevatedSurface,
                items: [
                  for (final priority in TaskPriority.values)
                    DropdownMenuItem(
                      value: priority,
                      child: Text('${priority.label} priority'),
                    ),
                ],
                onChanged: (value) {
                  if (value != null) setState(() => _priority = value);
                },
              ),
              const SizedBox(height: AppSpacing.md),
              Text('Summary', style: textTheme.labelMedium),
              const SizedBox(height: 8),
              TextField(
                controller: _summaryController,
                minLines: 3,
                maxLines: 5,
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                'Completed work (one per line)',
                style: textTheme.labelMedium,
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _completedController,
                minLines: 3,
                maxLines: 6,
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                'Risks and issues (one per line)',
                style: textTheme.labelMedium,
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _risksController,
                minLines: 2,
                maxLines: 5,
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                'Next-shift instructions (one per line)',
                style: textTheme.labelMedium,
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _nextController,
                minLines: 2,
                maxLines: 5,
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _isSaving ? null : () => Navigator.of(context).pop(false),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _isSaving ? null : _save,
          child: _isSaving
              ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Text('Save changes'),
        ),
      ],
    );
  }
}
