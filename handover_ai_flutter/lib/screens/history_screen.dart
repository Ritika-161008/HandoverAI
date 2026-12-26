// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../models/handover_models.dart';
import '../state/handover_store.dart';
import '../theme/app_theme.dart';
import '../widgets/brand_mark.dart';
import '../widgets/common_widgets.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({
    super.key,
    required this.store,
    required this.onOpenReport,
    required this.onCreateHandover,
  });

  final HandoverStore store;
  final ValueChanged<String> onOpenReport;
  final VoidCallback onCreateHandover;

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  final _searchController = TextEditingController();
  ShiftType? _shiftFilter;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final palette = AppThemePalette.of(context);
    final textTheme = Theme.of(context).textTheme;
    final isWide = MediaQuery.sizeOf(context).width >= 680;
    final query = _searchController.text.trim().toLowerCase();

    final reports = widget.store.reports.where((report) {
      if (report.isLocalDraft) return false;
      if (_shiftFilter != null &&
          report.outgoingShift != _shiftFilter &&
          report.incomingShift != _shiftFilter) {
        return false;
      }
      if (query.isNotEmpty) {
        final haystack =
            '${report.employeeName} ${report.summary} ${report.rawNotes} '
                    '${report.shiftTransitionLabel}'
                .toLowerCase();
        if (!haystack.contains(query)) return false;
      }
      return true;
    }).toList();

    return ResponsivePageBody(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const ContinuousLoopMark(size: 22),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'History',
                            style: isWide
                                ? textTheme.headlineLarge
                                : textTheme.headlineMedium,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Previous shift handovers for ${HandoverStore.restaurantName}.',
                      style: textTheme.bodyLarge?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              IconButton(
                onPressed: widget.store.isLoading
                    ? null
                    : widget.store.refreshFromServer,
                tooltip: 'Refresh history',
                icon: const Icon(Icons.refresh_rounded, size: 20),
              ),
              if (isWide) ...[
                const SizedBox(width: AppSpacing.xs),
                FilledButton.icon(
                  onPressed: widget.onCreateHandover,
                  icon: const Icon(Icons.add_rounded, size: 18),
                  label: const Text('New handover'),
                ),
              ],
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          if (widget.store.isLoading) ...[
            const LinearProgressIndicator(),
            const SizedBox(height: AppSpacing.md),
          ],
          if (widget.store.loadError case final error?) ...[
            SurfaceCard(
              child: Row(
                children: [
                  Icon(Icons.error_outline, color: colors.error),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(child: Text(error)),
                  TextButton(
                    onPressed: widget.store.refreshFromServer,
                    child: const Text('Retry'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),
          ],
          TextField(
            controller: _searchController,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              hintText: 'Search by employee or shift notes',
              prefixIcon: Icon(
                Icons.search_rounded,
                size: 20,
                color: palette.textMuted,
              ),
              suffixIcon: _searchController.text.isEmpty
                  ? null
                  : IconButton(
                      onPressed: () {
                        _searchController.clear();
                        setState(() {});
                      },
                      icon: const Icon(Icons.close_rounded, size: 18),
                      tooltip: 'Clear search',
                    ),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _ShiftFilterPill(
                label: 'All shifts',
                selected: _shiftFilter == null,
                onTap: () => setState(() => _shiftFilter = null),
              ),
              for (final shift in ShiftType.values)
                _ShiftFilterPill(
                  label: shift.label,
                  selected: _shiftFilter == shift,
                  onTap: () => setState(() => _shiftFilter = shift),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          if (reports.isEmpty)
            EmptyStateCard(
              icon: Icons.history_rounded,
              title: 'No handovers found',
              description:
                  'No previous reports match your current filter. Try clearing the search.',
              action: (_shiftFilter != null || query.isNotEmpty)
                  ? OutlinedButton(
                      onPressed: () {
                        _searchController.clear();
                        setState(() => _shiftFilter = null);
                      },
                      child: const Text('Reset filters'),
                    )
                  : null,
            )
          else
            Column(
              children: [
                for (var i = 0; i < reports.length; i++) ...[
                  _HistoryTile(
                    report: reports[i],
                    onOpenReport: () => widget.onOpenReport(reports[i].id),
                  ),
                  if (i < reports.length - 1)
                    const SizedBox(height: AppSpacing.sm + 4),
                ],
              ],
            ),
        ],
      ),
    );
  }
}

class _ShiftFilterPill extends StatelessWidget {
  const _ShiftFilterPill({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AppThemePalette.of(context);
    final colors = Theme.of(context).colorScheme;
    final radius = BorderRadius.circular(AppSpacing.radiusPill);

    return Material(
      color: selected ? palette.filterSelectedSurface : colors.surface,
      borderRadius: radius,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
          decoration: BoxDecoration(
            borderRadius: radius,
            border: Border.all(
              color: selected ? palette.filterSelectedSurface : palette.border,
            ),
          ),
          child: Text(
            label,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: selected
                  ? palette.filterSelectedForeground
                  : colors.onSurfaceVariant,
            ),
          ),
        ),
      ),
    );
  }
}

class _HistoryTile extends StatelessWidget {
  const _HistoryTile({
    required this.report,
    required this.onOpenReport,
  });

  final HandoverReport report;
  final VoidCallback onOpenReport;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final palette = AppThemePalette.of(context);
    final textTheme = Theme.of(context).textTheme;
    final isWide = MediaQuery.sizeOf(context).width >= 640;

    final infoBlock = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 6,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(
              report.shiftTransitionLabel,
              style: textTheme.titleMedium,
            ),
            ReportStatusBadge(status: report.status),
            PriorityBadge(priority: report.priority),
          ],
        ),
        const SizedBox(height: 6),
        Text(
          '${formatShortDate(report.date)} · '
          '${report.employeeName.trim().isEmpty ? 'Not specified' : report.employeeName}',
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
    );

    final openButton = OutlinedButton.icon(
      onPressed: onOpenReport,
      icon: const Icon(Icons.arrow_forward_rounded, size: 16),
      label: const Text('Open report'),
      iconAlignment: IconAlignment.end,
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
      ),
    );

    return SurfaceCard(
      onTap: onOpenReport,
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 18),
      child: isWide
          ? Row(
              children: [
                Expanded(child: infoBlock),
                const SizedBox(width: AppSpacing.lg),
                openButton,
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                infoBlock,
                const SizedBox(height: AppSpacing.md),
                openButton,
              ],
            ),
    );
  }
}
