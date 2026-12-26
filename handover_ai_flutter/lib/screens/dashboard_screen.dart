import 'dart:async';

// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../models/handover_models.dart';
import '../state/handover_store.dart';
import '../theme/app_theme.dart';
import '../widgets/brand_mark.dart';
import '../widgets/common_widgets.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({
    super.key,
    required this.store,
    required this.onCreateHandover,
    required this.onOpenReport,
    required this.onOpenTasks,
    required this.onOpenHistory,
  });

  final HandoverStore store;
  final VoidCallback onCreateHandover;
  final ValueChanged<String> onOpenReport;
  final VoidCallback onOpenTasks;
  final VoidCallback onOpenHistory;

  Future<void> _completeTask(
    BuildContext context,
    HandoverTask task,
  ) async {
    try {
      await store.updateTaskStatus(task.id, TaskStatus.completed);
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Marked "${task.title}" completed.')),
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
    final reports = store.reports;
    final approvedReports = reports
        .where((report) => !report.isLocalDraft)
        .toList();
    final latestReports = reports.take(3).toList();
    final pendingTasks = store.tasks
        .where((t) => t.status != TaskStatus.completed)
        .take(3)
        .toList();
    final isWide =
        MediaQuery.sizeOf(context).width >= AppSpacing.desktopBreakpoint;

    return ResponsivePageBody(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _WelcomeHeader(
            isWide: isWide,
            onCreateHandover: onCreateHandover,
          ),
          const SizedBox(height: AppSpacing.lg),
          if (store.isLoading) ...[
            const LinearProgressIndicator(),
            const SizedBox(height: AppSpacing.md),
          ],
          if (store.loadError case final error?) ...[
            SurfaceCard(
              child: Row(
                children: [
                  Icon(Icons.error_outline, color: colors.error),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(child: Text(error)),
                  TextButton(
                    onPressed: store.refreshFromServer,
                    child: const Text('Retry'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),
          ] else ...[
            const PreviewNoticeBanner(
              message:
                  'Approved handovers and tasks are saved to your Serverpod account. '
                  'Notes are organized with a transparent rule-based parser.',
            ),
          ],
          const SizedBox(height: AppSpacing.xl),
          _CompactSummaryRow(
            isWide: isWide,
            pendingCount: store.pendingTasksCount,
            highPriorityCount: store.highPriorityPendingCount,
            handoversCount: store.recentHandoversCount,
            latestShiftLabel: approvedReports.isNotEmpty
                ? approvedReports.first.shiftTransitionLabel
                : 'No shifts logged yet',
            onTapTasks: onOpenTasks,
            onTapHistory: onOpenHistory,
          ),
          const SizedBox(height: AppSpacing.xl + 8),
          SectionHeader(
            title: 'Latest handovers',
            subtitle: 'Review recent shift notes before the next service.',
            action: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  onPressed: store.isLoading ? null : store.refreshFromServer,
                  tooltip: 'Refresh from server',
                  icon: const Icon(Icons.refresh_rounded, size: 19),
                ),
                TextButton.icon(
                  onPressed: onOpenHistory,
                  icon: const Icon(Icons.arrow_forward_rounded, size: 16),
                  label: const Text('View all'),
                  iconAlignment: IconAlignment.end,
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          if (latestReports.isEmpty)
            EmptyStateCard(
              icon: Icons.article_outlined,
              title: 'No handovers yet',
              description:
                  'Create your first shift handover so the incoming team has everything they need.',
              action: FilledButton.icon(
                onPressed: onCreateHandover,
                icon: const Icon(Icons.add_rounded, size: 18),
                label: const Text('Create Handover'),
              ),
            )
          else
            Column(
              children: [
                for (var i = 0; i < latestReports.length; i++) ...[
                  _LatestHandoverTile(
                    report: latestReports[i],
                    onTap: () => onOpenReport(latestReports[i].id),
                  ),
                  if (i < latestReports.length - 1)
                    const SizedBox(height: AppSpacing.sm + 4),
                ],
              ],
            ),
          if (pendingTasks.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.xl + 8),
            SectionHeader(
              title: 'Pending tasks',
              subtitle: 'A quiet snapshot of what needs attention next.',
              action: TextButton(
                onPressed: onOpenTasks,
                child: const Text('Manage tasks'),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            SurfaceCard(
              padding: EdgeInsets.zero,
              child: Column(
                children: [
                  for (var i = 0; i < pendingTasks.length; i++) ...[
                    _QuickTaskRow(
                      task: pendingTasks[i],
                      isUpdating: store.isUpdatingTask(pendingTasks[i].id),
                      onToggleDone: () {
                        unawaited(
                          _completeTask(context, pendingTasks[i]),
                        );
                      },
                      onTap: onOpenTasks,
                    ),
                    if (i < pendingTasks.length - 1)
                      const Divider(height: 1, indent: 56),
                  ],
                ],
              ),
            ),
          ],
          const SizedBox(height: AppSpacing.xl),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const ContinuousLoopMark(size: 16),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  'The Daily Brew · HandoverAI',
                  style: textTheme.bodySmall?.copyWith(
                    color: palette.textMuted,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _WelcomeHeader extends StatelessWidget {
  const _WelcomeHeader({
    required this.isWide,
    required this.onCreateHandover,
  });

  final bool isWide;
  final VoidCallback onCreateHandover;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final titleBlock = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const ContinuousLoopMark(size: 18),
            const SizedBox(width: 8),
            Text(
              HandoverStore.restaurantName.toUpperCase(),
              style: textTheme.labelSmall?.copyWith(
                color: colors.primary,
                letterSpacing: 1.2,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          'Welcome back',
          style: isWide ? textTheme.displayLarge : textTheme.headlineLarge,
        ),
        const SizedBox(height: 6),
        Text(
          kBrandTagline,
          style: textTheme.bodyLarge?.copyWith(
            color: colors.onSurfaceVariant,
          ),
        ),
      ],
    );

    final createButton = FilledButton.icon(
      onPressed: onCreateHandover,
      icon: const Icon(Icons.add_rounded, size: 20),
      label: const Text('Create Handover'),
      style: FilledButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      ),
    );

    if (isWide) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(child: titleBlock),
          const SizedBox(width: AppSpacing.lg),
          createButton,
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        titleBlock,
        const SizedBox(height: AppSpacing.lg),
        createButton,
      ],
    );
  }
}

class _CompactSummaryRow extends StatelessWidget {
  const _CompactSummaryRow({
    required this.isWide,
    required this.pendingCount,
    required this.highPriorityCount,
    required this.handoversCount,
    required this.latestShiftLabel,
    required this.onTapTasks,
    required this.onTapHistory,
  });

  final bool isWide;
  final int pendingCount;
  final int highPriorityCount;
  final int handoversCount;
  final String latestShiftLabel;
  final VoidCallback onTapTasks;
  final VoidCallback onTapHistory;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final palette = AppThemePalette.of(context);
    final tasksCard = _SummaryCard(
      icon: Icons.checklist_rounded,
      iconBackground: palette.sageTint,
      iconColor: colors.secondary,
      label: 'Pending tasks',
      value: '$pendingCount',
      detail: highPriorityCount > 0
          ? '$highPriorityCount high priority to review'
          : 'All high-priority tasks are clear',
      onTap: onTapTasks,
    );

    final handoversCard = _SummaryCard(
      icon: Icons.description_outlined,
      iconBackground: palette.terracottaTint,
      iconColor: colors.primary,
      label: 'Recent handovers',
      value: '$handoversCount',
      detail: 'Latest: $latestShiftLabel',
      onTap: onTapHistory,
    );

    if (isWide) {
      return Row(
        children: [
          Expanded(child: tasksCard),
          const SizedBox(width: AppSpacing.md),
          Expanded(child: handoversCard),
        ],
      );
    }

    return Column(
      children: [
        tasksCard,
        const SizedBox(height: AppSpacing.sm + 4),
        handoversCard,
      ],
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({
    required this.icon,
    required this.iconBackground,
    required this.iconColor,
    required this.label,
    required this.value,
    required this.detail,
    required this.onTap,
  });

  final IconData icon;
  final Color iconBackground;
  final Color iconColor;
  final String label;
  final String value;
  final String detail;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final palette = AppThemePalette.of(context);
    final textTheme = Theme.of(context).textTheme;

    return SurfaceCard(
      onTap: onTap,
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 20),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: iconBackground,
              borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
            ),
            child: Icon(icon, color: iconColor, size: 22),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: textTheme.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 2),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Text(
                      value,
                      style: textTheme.headlineMedium?.copyWith(
                        height: 1.15,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        detail,
                        style: textTheme.bodySmall?.copyWith(
                          color: palette.textMuted,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Icon(
            Icons.chevron_right_rounded,
            size: 20,
            color: palette.textMuted,
          ),
        ],
      ),
    );
  }
}

class _LatestHandoverTile extends StatelessWidget {
  const _LatestHandoverTile({
    required this.report,
    required this.onTap,
  });

  final HandoverReport report;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AppThemePalette.of(context);
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return SurfaceCard(
      onTap: onTap,
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      report.shiftTransitionLabel,
                      style: textTheme.titleMedium,
                    ),
                    ReportStatusBadge(status: report.status),
                    if (report.isLocalDraft)
                      PillBadge(
                        label: 'Local draft',
                        backgroundColor: palette.terracottaTint,
                        foregroundColor: colors.onSurface,
                      ),
                    if (report.priority == TaskPriority.high)
                      PriorityBadge(priority: report.priority),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Icon(
                Icons.chevron_right_rounded,
                size: 20,
                color: palette.textMuted,
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            '${report.employeeName.trim().isEmpty ? 'Not specified' : report.employeeName}'
            ' · ${formatRelativeDay(report.date)}',
            style: textTheme.bodySmall?.copyWith(color: palette.textMuted),
          ),
          const SizedBox(height: 8),
          Text(
            report.summary.trim().isEmpty ? 'Not specified' : report.summary,
            style: textTheme.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class _QuickTaskRow extends StatelessWidget {
  const _QuickTaskRow({
    required this.task,
    required this.isUpdating,
    required this.onToggleDone,
    required this.onTap,
  });

  final HandoverTask task;
  final bool isUpdating;
  final VoidCallback onToggleDone;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AppThemePalette.of(context);
    final textTheme = Theme.of(context).textTheme;
    final showInlinePriority = MediaQuery.sizeOf(context).width >= 560;

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            if (isUpdating)
              const Padding(
                padding: EdgeInsets.all(14),
                child: SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              )
            else
              IconButton(
                onPressed: onToggleDone,
                tooltip: 'Mark as completed',
                icon: Icon(
                  Icons.radio_button_unchecked_rounded,
                  color: palette.textMuted,
                  size: 20,
                ),
              ),
            const SizedBox(width: 4),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(task.title, style: textTheme.bodyMedium),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      if (!showInlinePriority)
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
            if (showInlinePriority) ...[
              const SizedBox(width: AppSpacing.sm),
              PriorityBadge(priority: task.priority),
            ],
          ],
        ),
      ),
    );
  }
}
