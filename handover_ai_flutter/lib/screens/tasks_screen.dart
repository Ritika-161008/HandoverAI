import 'dart:async';

// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../models/handover_models.dart';
import '../state/handover_store.dart';
import '../theme/app_theme.dart';
import '../widgets/brand_mark.dart';
import '../widgets/common_widgets.dart';

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key, required this.store});

  final HandoverStore store;

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  TaskStatus? _statusFilter;
  TaskPriority? _priorityFilter;

  Future<void> _showAddTaskDialog() async {
    final added = await showDialog<bool>(
      context: context,
      builder: (context) => _AddTaskDialog(store: widget.store),
    );
    if (added == true && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Task saved successfully.')),
      );
    }
  }

  Future<void> _updateTaskStatus(String id, TaskStatus status) async {
    try {
      await widget.store.updateTaskStatus(id, status);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Task marked as ${status.label}.')),
      );
    } catch (error) {
      if (!mounted) return;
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
    final isWide = MediaQuery.sizeOf(context).width >= 680;

    final filteredTasks = widget.store.tasks.where((task) {
      if (_statusFilter != null && task.status != _statusFilter) return false;
      if (_priorityFilter != null && task.priority != _priorityFilter) {
        return false;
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
                            'Tasks',
                            style: isWide
                                ? textTheme.headlineLarge
                                : textTheme.headlineMedium,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '${widget.store.pendingTasksCount} open tasks across recent shifts.',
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
                tooltip: 'Refresh tasks',
                icon: const Icon(Icons.refresh_rounded, size: 20),
              ),
              const SizedBox(width: AppSpacing.xs),
              FilledButton.icon(
                onPressed: _showAddTaskDialog,
                style: AppButtonStyles.secondary(context),
                icon: const Icon(Icons.add_rounded, size: 18),
                label: const Text('Add task'),
              ),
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
          Wrap(
            spacing: 8,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            alignment: WrapAlignment.spaceBetween,
            children: [
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _FilterChipButton(
                    label: 'All',
                    selected: _statusFilter == null,
                    onTap: () => setState(() => _statusFilter = null),
                  ),
                  for (final status in TaskStatus.values)
                    _FilterChipButton(
                      label: status.label,
                      selected: _statusFilter == status,
                      onTap: () => setState(() => _statusFilter = status),
                    ),
                ],
              ),
              SizedBox(
                width: 210,
                child: DropdownButtonFormField<TaskPriority?>(
                  key: ValueKey(_priorityFilter),
                  initialValue: _priorityFilter,
                  isExpanded: true,
                  dropdownColor: palette.elevatedSurface,
                  isDense: true,
                  decoration: const InputDecoration(
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 10,
                    ),
                  ),
                  items: [
                    const DropdownMenuItem(
                      value: null,
                      child: Text(
                        'All priorities',
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    for (final priority in TaskPriority.values)
                      DropdownMenuItem(
                        value: priority,
                        child: Text(
                          '${priority.label} priority',
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                  ],
                  onChanged: (value) => setState(() => _priorityFilter = value),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          if (filteredTasks.isEmpty)
            EmptyStateCard(
              icon: Icons.task_alt_rounded,
              title: 'No matching tasks',
              description:
                  'Try adjusting your filters or add a new task for the next shift.',
              action: (_statusFilter != null || _priorityFilter != null)
                  ? OutlinedButton(
                      onPressed: () => setState(() {
                        _statusFilter = null;
                        _priorityFilter = null;
                      }),
                      child: const Text('Clear filters'),
                    )
                  : null,
            )
          else
            Column(
              children: [
                for (var i = 0; i < filteredTasks.length; i++) ...[
                  _TaskCard(
                    key: ValueKey(filteredTasks[i].id),
                    task: filteredTasks[i],
                    isUpdating: widget.store.isUpdatingTask(
                      filteredTasks[i].id,
                    ),
                    onStatusChanged: (status) {
                      unawaited(
                        _updateTaskStatus(filteredTasks[i].id, status),
                      );
                    },
                  ),
                  if (i < filteredTasks.length - 1)
                    const SizedBox(height: AppSpacing.sm + 4),
                ],
              ],
            ),
        ],
      ),
    );
  }
}

class _FilterChipButton extends StatelessWidget {
  const _FilterChipButton({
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
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 9),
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

class _TaskCard extends StatelessWidget {
  const _TaskCard({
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
    final isWide = MediaQuery.sizeOf(context).width >= 600;

    final details = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          task.title,
          style: textTheme.titleMedium?.copyWith(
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
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 6,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            PriorityBadge(priority: task.priority),
            CategoryBadge(category: task.category),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.person_outline_rounded,
                  size: 13,
                  color: palette.textMuted,
                ),
                const SizedBox(width: 4),
                Flexible(
                  child: Text(
                    'Owner: ${task.assignedTo.isEmpty ? 'Not specified' : task.assignedTo}',
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.bodySmall?.copyWith(
                      color: palette.textMuted,
                    ),
                  ),
                ),
              ],
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.schedule_rounded,
                  size: 13,
                  color: palette.textMuted,
                ),
                const SizedBox(width: 4),
                Flexible(
                  child: Text(
                    'Deadline: ${task.dueLabel.isEmpty ? 'Not specified' : task.dueLabel}',
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.bodySmall?.copyWith(
                      color: palette.textMuted,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );

    final statusControl = SizedBox(
      width: 168,
      child: DropdownButtonFormField<TaskStatus>(
        key: ValueKey('task-status-${task.id}-${task.status.name}'),
        initialValue: task.status,
        isExpanded: true,
        isDense: true,
        dropdownColor: palette.elevatedSurface,
        decoration: InputDecoration(
          filled: true,
          fillColor: switch (task.status) {
            TaskStatus.pending => palette.statusPendingSurface,
            TaskStatus.inProgress => palette.terracottaTint,
            TaskStatus.completed => palette.sageTint,
          },
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 9,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
            borderSide: BorderSide.none,
          ),
        ),
        style: textTheme.labelMedium?.copyWith(
          color: switch (task.status) {
            TaskStatus.pending => palette.statusPendingForeground,
            TaskStatus.inProgress => palette.statusInProgressForeground,
            TaskStatus.completed => palette.statusCompletedForeground,
          },
        ),
        items: [
          for (final status in TaskStatus.values)
            DropdownMenuItem(
              value: status,
              child: Text(
                status.label,
                overflow: TextOverflow.ellipsis,
              ),
            ),
        ],
        onChanged: isUpdating
            ? null
            : (value) {
                if (value != null) onStatusChanged(value);
              },
      ),
    );

    return SurfaceCard(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      child: isWide
          ? Row(
              children: [
                Expanded(child: details),
                const SizedBox(width: AppSpacing.md),
                statusControl,
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                details,
                const SizedBox(height: AppSpacing.md),
                statusControl,
              ],
            ),
    );
  }
}

class _AddTaskDialog extends StatefulWidget {
  const _AddTaskDialog({required this.store});

  final HandoverStore store;

  @override
  State<_AddTaskDialog> createState() => _AddTaskDialogState();
}

class _AddTaskDialogState extends State<_AddTaskDialog> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  TaskPriority _priority = TaskPriority.medium;
  TaskCategory _category = TaskCategory.service;
  bool _isSaving = false;

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_isSaving) return;
    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() => _isSaving = true);
    try {
      await widget.store.addTask(
        title: _titleController.text,
        priority: _priority,
        category: _category,
      );
      if (mounted) Navigator.of(context).pop(true);
    } catch (error) {
      if (!mounted) return;
      setState(() => _isSaving = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not save task: $error')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final palette = AppThemePalette.of(context);
    final textTheme = Theme.of(context).textTheme;

    return AlertDialog(
      title: Text('Add task', style: textTheme.headlineSmall),
      content: SizedBox(
        width: 440,
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Task description', style: textTheme.labelMedium),
              const SizedBox(height: 8),
              TextFormField(
                controller: _titleController,
                autofocus: true,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                  hintText: 'e.g. Restock oat milk before 3 PM',
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter a task description.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppSpacing.md),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Priority', style: textTheme.labelMedium),
                        const SizedBox(height: 8),
                        DropdownButtonFormField<TaskPriority>(
                          initialValue: _priority,
                          isExpanded: true,
                          dropdownColor: palette.elevatedSurface,
                          items: [
                            for (final priority in TaskPriority.values)
                              DropdownMenuItem(
                                value: priority,
                                child: Text(priority.label),
                              ),
                          ],
                          onChanged: (value) {
                            if (value != null) {
                              setState(() => _priority = value);
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Category', style: textTheme.labelMedium),
                        const SizedBox(height: 8),
                        DropdownButtonFormField<TaskCategory>(
                          initialValue: _category,
                          isExpanded: true,
                          dropdownColor: palette.elevatedSurface,
                          items: [
                            for (final category in TaskCategory.values)
                              DropdownMenuItem(
                                value: category,
                                child: Text(category.label),
                              ),
                          ],
                          onChanged: (value) {
                            if (value != null) {
                              setState(() => _category = value);
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                'No owner or deadline is assigned unless one is added later.',
                style: textTheme.bodySmall?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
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
              : const Text('Add task'),
        ),
      ],
    );
  }
}
