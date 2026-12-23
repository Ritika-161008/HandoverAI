// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../models/handover_models.dart';
import '../state/handover_store.dart';
import '../theme/app_theme.dart';
import '../widgets/brand_mark.dart';
import '../widgets/common_widgets.dart';

class CreateHandoverScreen extends StatefulWidget {
  const CreateHandoverScreen({
    super.key,
    required this.store,
    required this.onReportCreated,
  });

  final HandoverStore store;
  final ValueChanged<String> onReportCreated;

  @override
  State<CreateHandoverScreen> createState() => _CreateHandoverScreenState();
}

class _CreateHandoverScreenState extends State<CreateHandoverScreen> {
  final _formKey = GlobalKey<FormState>();
  final _employeeController = TextEditingController();
  final _notesController = TextEditingController();

  ShiftType _outgoingShift = ShiftType.morning;
  ShiftType _incomingShift = ShiftType.afternoon;
  DateTime _selectedDate = DateTime.now();

  @override
  void dispose() {
    _employeeController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(now.year - 1),
      lastDate: DateTime(now.year + 1),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: Theme.of(context).colorScheme.copyWith(
              primary: AppColors.primary,
              onPrimary: AppColors.surface,
              surface: AppColors.surface,
              onSurface: AppColors.textPrimary,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  void _onMicPressed() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Voice dictation is not connected yet. Please type your shift notes below.',
        ),
      ),
    );
  }

  void _loadSampleNotes() {
    setState(() {
      if (_employeeController.text.trim().isEmpty) {
        _employeeController.text = 'Jordan Lee';
      }
      _notesController.text =
          'Done: Backflushed espresso machine and wiped down milk bar.\n'
          'Done: Restocked takeaway cups and napkins at the front counter.\n'
          'Order extra whole milk before tomorrow morning delivery.\n'
          'Risk: Low on vanilla syrup (about 1 bottle left).\n'
          'Next: Check pastry case temperature before closing at 8 PM.';
    });
  }

  void _generateReport() {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final report = widget.store.createReportFromNotes(
      employeeName: _employeeController.text,
      outgoingShift: _outgoingShift,
      incomingShift: _incomingShift,
      date: _selectedDate,
      rawNotes: _notesController.text,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Draft report organized locally from your notes (in memory).',
        ),
      ),
    );

    widget.onReportCreated(report.id);
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final isWide = MediaQuery.sizeOf(context).width >= 680;

    return ResponsivePageBody(
      maxWidth: 780,
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                const ContinuousLoopMark(size: 24),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Create handover',
                    style: isWide
                        ? textTheme.headlineLarge
                        : textTheme.headlineMedium,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              'Jot down what happened during your shift so the next team starts ready.',
              style: textTheme.bodyLarge?.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            const PreviewNoticeBanner(
              message:
                  'Generate Report organizes your notes into sections locally in memory. '
                  'No AI call or database save is performed yet.',
            ),
            const SizedBox(height: AppSpacing.lg),
            SurfaceCard(
              padding: EdgeInsets.all(isWide ? 32 : 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text('Shift details', style: textTheme.titleLarge),
                  const SizedBox(height: AppSpacing.md),
                  if (isWide)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 3,
                          child: _buildEmployeeField(textTheme),
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          flex: 2,
                          child: _buildDateField(textTheme),
                        ),
                      ],
                    )
                  else ...[
                    _buildEmployeeField(textTheme),
                    const SizedBox(height: AppSpacing.md),
                    _buildDateField(textTheme),
                  ],
                  const SizedBox(height: AppSpacing.md),
                  if (isWide)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: _buildShiftDropdown(
                            label: 'Outgoing shift',
                            value: _outgoingShift,
                            onChanged: (value) {
                              if (value != null) {
                                setState(() => _outgoingShift = value);
                              }
                            },
                            textTheme: textTheme,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: _buildShiftDropdown(
                            label: 'Incoming shift',
                            value: _incomingShift,
                            onChanged: (value) {
                              if (value != null) {
                                setState(() => _incomingShift = value);
                              }
                            },
                            textTheme: textTheme,
                          ),
                        ),
                      ],
                    )
                  else ...[
                    _buildShiftDropdown(
                      label: 'Outgoing shift',
                      value: _outgoingShift,
                      onChanged: (value) {
                        if (value != null) {
                          setState(() => _outgoingShift = value);
                        }
                      },
                      textTheme: textTheme,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    _buildShiftDropdown(
                      label: 'Incoming shift',
                      value: _incomingShift,
                      onChanged: (value) {
                        if (value != null) {
                          setState(() => _incomingShift = value);
                        }
                      },
                      textTheme: textTheme,
                    ),
                  ],
                  const SizedBox(height: AppSpacing.xl),
                  const Divider(),
                  const SizedBox(height: AppSpacing.lg),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Text('Shift notes', style: textTheme.titleLarge),
                      ),
                      TextButton(
                        onPressed: _loadSampleNotes,
                        child: const Text('Load sample notes'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Write one note per line. Tip: start lines with Done:, Risk:, or Next: '
                    'to group them automatically into the draft report.',
                    style: textTheme.bodySmall?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  TextFormField(
                    controller: _notesController,
                    minLines: 8,
                    maxLines: 14,
                    textCapitalization: TextCapitalization.sentences,
                    style: textTheme.bodyLarge?.copyWith(height: 1.6),
                    decoration: const InputDecoration(
                      hintText:
                          'Done: Cleaned steam wands and calibrated grinder #1\n'
                          'Risk: Oat milk is down to 4 cartons\n'
                          'Order extra almond croissants before tomorrow\n'
                          'Next: Check patio tables before evening service',
                      alignLabelWithHint: true,
                      contentPadding: EdgeInsets.all(18),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter at least one shift note.';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: AppSpacing.md,
                    runSpacing: AppSpacing.md,
                    children: [
                      OutlinedButton.icon(
                        onPressed: _onMicPressed,
                        icon: const Icon(Icons.mic_none_rounded, size: 20),
                        label: const Text('Voice note (coming soon)'),
                      ),
                      FilledButton.icon(
                        onPressed: _generateReport,
                        icon: const Icon(Icons.article_outlined, size: 19),
                        label: const Text('Generate Report'),
                        style: FilledButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 28,
                            vertical: 16,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmployeeField(TextTheme textTheme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Employee name', style: textTheme.labelMedium),
        const SizedBox(height: 8),
        TextFormField(
          controller: _employeeController,
          textCapitalization: TextCapitalization.words,
          decoration: const InputDecoration(
            hintText: 'e.g. Maya Patel',
            prefixIcon: Icon(
              Icons.person_outline_rounded,
              size: 20,
              color: AppColors.textMuted,
            ),
          ),
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Please enter your name.';
            }
            return null;
          },
        ),
      ],
    );
  }

  Widget _buildDateField(TextTheme textTheme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Date', style: textTheme.labelMedium),
        const SizedBox(height: 8),
        InkWell(
          onTap: _pickDate,
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          child: InputDecorator(
            decoration: const InputDecoration(
              prefixIcon: Icon(
                Icons.calendar_today_outlined,
                size: 18,
                color: AppColors.textMuted,
              ),
            ),
            child: Text(
              formatShortDate(_selectedDate),
              style: textTheme.bodyMedium,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildShiftDropdown({
    required String label,
    required ShiftType value,
    required ValueChanged<ShiftType?> onChanged,
    required TextTheme textTheme,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: textTheme.labelMedium),
        const SizedBox(height: 8),
        DropdownButtonFormField<ShiftType>(
          initialValue: value,
          isExpanded: true,
          decoration: const InputDecoration(
            prefixIcon: Icon(
              Icons.schedule_rounded,
              size: 19,
              color: AppColors.textMuted,
            ),
          ),
          dropdownColor: AppColors.surface,
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          items: [
            for (final shift in ShiftType.values)
              DropdownMenuItem(
                value: shift,
                child: Text(shift.label),
              ),
          ],
          onChanged: onChanged,
        ),
      ],
    );
  }
}
