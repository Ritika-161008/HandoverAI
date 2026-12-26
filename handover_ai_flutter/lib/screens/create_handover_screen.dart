import 'dart:async';

// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../models/handover_models.dart';
import '../services/speech_recognition.dart';
import '../state/handover_store.dart';
import '../theme/app_theme.dart';
import '../widgets/brand_mark.dart';
import '../widgets/common_widgets.dart';

class CreateHandoverScreen extends StatefulWidget {
  const CreateHandoverScreen({
    super.key,
    required this.store,
    required this.onReportCreated,
    this.speechRecognition,
  });

  final HandoverStore store;
  final ValueChanged<String> onReportCreated;
  final SpeechRecognition? speechRecognition;

  @override
  State<CreateHandoverScreen> createState() => _CreateHandoverScreenState();
}

class _CreateHandoverScreenState extends State<CreateHandoverScreen> {
  final _formKey = GlobalKey<FormState>();
  final _employeeController = TextEditingController();
  final _notesController = TextEditingController();
  late final SpeechRecognition _speechRecognition;

  ShiftType _outgoingShift = ShiftType.morning;
  ShiftType _incomingShift = ShiftType.afternoon;
  DateTime _selectedDate = DateTime.now();
  List<SpeechLocale> _preferredLocales = [];
  String? _selectedLocaleId;
  String _recognizedWords = '';
  String? _voiceMessage;
  bool _voiceMessageIsError = false;
  bool _speechInitialized = false;
  bool _isPreparingSpeech = false;
  bool _isListening = false;
  bool _speechSessionActive = false;
  bool _isGenerating = false;
  Completer<void>? _speechCompletion;

  @override
  void initState() {
    super.initState();
    _speechRecognition = widget.speechRecognition ?? BrowserSpeechRecognition();
  }

  @override
  void dispose() {
    final shouldCancelSpeech = _speechSessionActive;
    _speechSessionActive = false;
    if (shouldCancelSpeech) {
      unawaited(_speechRecognition.cancel());
    }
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
    );
    if (picked != null) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  Future<void> _startSpeech() async {
    if (_isPreparingSpeech || _speechSessionActive) return;

    setState(() {
      _isPreparingSpeech = true;
      _voiceMessage = null;
      _voiceMessageIsError = false;
      _recognizedWords = '';
    });

    try {
      if (!_speechInitialized) {
        final available = await _speechRecognition.initialize(
          onStatus: _onSpeechStatus,
          onError: _onSpeechError,
        );
        if (!mounted) return;
        if (!available) {
          _showVoiceMessage(
            'Speech recognition is unavailable. Check browser support and '
            'microphone permission; you can still type your notes.',
            isError: true,
          );
          return;
        }
        _speechInitialized = true;

        try {
          final locales = await _speechRecognition.locales();
          if (!mounted) return;
          final preferredLocales = locales
              .where(
                (locale) => const {'en-in', 'hi-in'}.contains(
                  locale.localeId.toLowerCase(),
                ),
              )
              .toList(growable: false);
          final defaultLocale = preferredLocales.where(
            (locale) => locale.localeId.toLowerCase() == 'en-in',
          );
          setState(() {
            _preferredLocales = preferredLocales;
            _selectedLocaleId = defaultLocale.isNotEmpty
                ? defaultLocale.first.localeId
                : preferredLocales.firstOrNull?.localeId;
          });
        } catch (error) {
          _showVoiceMessage(
            'Could not load speech language options ($error). '
            'Recognition will use the browser default.',
          );
        }
      }

      _speechSessionActive = true;
      await _speechRecognition.listen(
        localeId: _selectedLocaleId,
        onResult: _onSpeechResult,
      );
      if (!mounted || !_speechSessionActive) return;
      setState(() {
        _isListening = true;
        _voiceMessage =
            'Listening. Stop to add the words, or cancel to discard.';
        _voiceMessageIsError = false;
      });
    } catch (error) {
      _speechSessionActive = false;
      _showVoiceMessage(
        'Could not start speech recognition: $error. Check microphone '
        'permission and browser support.',
        isError: true,
      );
    } finally {
      if (mounted && _isPreparingSpeech) {
        setState(() => _isPreparingSpeech = false);
      }
    }
  }

  void _onSpeechResult(String words) {
    if (!mounted || !_speechSessionActive) return;
    setState(() => _recognizedWords = words);
  }

  void _onSpeechStatus(String status) {
    if (!mounted || !_speechSessionActive) return;
    if (status == 'listening') {
      setState(() {
        _isPreparingSpeech = false;
        _isListening = true;
        _voiceMessage =
            'Listening. Stop to add the words, or cancel to discard.';
        _voiceMessageIsError = false;
      });
    } else if (status == 'notListening') {
      setState(() {
        _isListening = false;
        _voiceMessage = 'Finishing speech recognition...';
      });
    } else if (status == 'done') {
      _finishSpeechSession(commit: true);
    }
  }

  void _onSpeechError(String error) {
    final message = switch (error.toLowerCase()) {
      'not-allowed' || 'service-not-allowed' =>
        'Microphone or speech-recognition permission was denied. Allow '
            'microphone access in your browser settings and try again.',
      'audio-capture' =>
        'No working microphone was found. Check that a microphone is '
            'connected and available to your browser.',
      'no-speech' =>
        'No speech was detected. Try again, or type your notes instead.',
      'network' =>
        'The browser speech service could not be reached. Check your '
            'connection and try again.',
      'language-not-supported' =>
        'The browser speech provider does not support this language. Choose '
            'another option or use the browser default.',
      _ => 'Speech recognition failed: $error.',
    };
    _finishSpeechSession(
      commit: true,
      message: message,
      isError: true,
    );
  }

  Future<void> _stopSpeech() async {
    if (!_speechSessionActive) return;
    final completion = Completer<void>();
    _speechCompletion = completion;
    setState(() {
      _isListening = false;
      _voiceMessage = 'Finishing speech recognition...';
    });
    try {
      await _speechRecognition.stop();
      if (!completion.isCompleted) {
        await completion.future.timeout(const Duration(seconds: 3));
      }
    } on TimeoutException {
      _finishSpeechSession(
        commit: true,
        message:
            'Speech recognition did not return its final result in time. '
            'The latest recognized words were added if available.',
        isError: true,
      );
    } catch (error) {
      _finishSpeechSession(
        commit: true,
        message: 'Could not stop speech recognition cleanly: $error.',
        isError: true,
      );
    }
  }

  Future<void> _cancelSpeech() async {
    if (!_speechSessionActive) return;
    _speechSessionActive = false;
    _recognizedWords = '';
    _completeSpeechWaiter();
    try {
      await _speechRecognition.cancel();
      if (!mounted) return;
      setState(() {
        _isListening = false;
        _voiceMessage = 'Dictation cancelled. No speech was added.';
        _voiceMessageIsError = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _isListening = false;
        _voiceMessage = 'Could not cancel speech recognition: $error.';
        _voiceMessageIsError = true;
      });
    }
  }

  void _finishSpeechSession({
    required bool commit,
    String? message,
    bool isError = false,
  }) {
    if (!_speechSessionActive) return;
    _speechSessionActive = false;
    final words = _recognizedWords.trim();
    _recognizedWords = '';
    if (commit && words.isNotEmpty) {
      _appendSpeechToNotes(words);
    }
    _completeSpeechWaiter();
    if (!mounted) return;
    setState(() {
      _isPreparingSpeech = false;
      _isListening = false;
      _voiceMessage =
          message ??
          (words.isEmpty
              ? 'No speech was recognized. You can try again or type your notes.'
              : 'Dictation added to your notes. You can edit it before generating.');
      _voiceMessageIsError = isError;
    });
  }

  void _appendSpeechToNotes(String words) {
    final existingNotes = _notesController.text;
    final separator = existingNotes.isEmpty || existingNotes.endsWith('\n')
        ? ''
        : '\n';
    final updatedNotes = '$existingNotes$separator${words.trimRight()}\n';
    _notesController.value = TextEditingValue(
      text: updatedNotes,
      selection: TextSelection.collapsed(offset: updatedNotes.length),
    );
  }

  void _showVoiceMessage(String message, {bool isError = false}) {
    if (!mounted) return;
    setState(() {
      _isPreparingSpeech = false;
      _isListening = false;
      _voiceMessage = message;
      _voiceMessageIsError = isError;
    });
  }

  void _completeSpeechWaiter() {
    final completion = _speechCompletion;
    _speechCompletion = null;
    if (completion != null && !completion.isCompleted) {
      completion.complete();
    }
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
    if (_isPreparingSpeech || _speechSessionActive || _isGenerating) return;
    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() => _isGenerating = true);
    try {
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
    } finally {
      if (mounted) {
        setState(() => _isGenerating = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final palette = AppThemePalette.of(context);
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
                color: colors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            const PreviewNoticeBanner(
              message:
                  'Generate Report organizes notes with transparent rules. '
                  'Approve the report to save it and its tasks to your account.',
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
                    'Write one note per line. Start lines with Done:, Risk:, or Next: '
                    'to organize them into the draft report.',
                    style: textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  TextFormField(
                    controller: _notesController,
                    minLines: 8,
                    maxLines: 14,
                    textCapitalization: TextCapitalization.sentences,
                    style: textTheme.bodyLarge?.copyWith(height: 1.6),
                    decoration: InputDecoration(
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
                      final hasContent = value
                          .split('\n')
                          .map(
                            (line) => line
                                .replaceFirst(RegExp(r'^\s*[-•*]\s*'), '')
                                .trim(),
                          )
                          .any((line) => line.isNotEmpty);
                      if (!hasContent) {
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
                      if (_isPreparingSpeech)
                        OutlinedButton.icon(
                          onPressed: null,
                          icon: const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                          label: const Text('Starting...'),
                        )
                      else if (_speechSessionActive) ...[
                        OutlinedButton.icon(
                          onPressed: _isListening ? _stopSpeech : null,
                          icon: Icon(
                            _isListening
                                ? Icons.stop_rounded
                                : Icons.hourglass_top_rounded,
                            size: 20,
                          ),
                          label: Text(
                            _isListening ? 'Stop dictation' : 'Finishing...',
                          ),
                        ),
                        OutlinedButton.icon(
                          onPressed: _cancelSpeech,
                          icon: const Icon(Icons.close_rounded, size: 20),
                          label: const Text('Cancel'),
                        ),
                      ] else
                        OutlinedButton.icon(
                          onPressed: _isPreparingSpeech ? null : _startSpeech,
                          icon: const Icon(Icons.mic_none_rounded, size: 20),
                          label: const Text('Start voice note'),
                        ),
                      if (_preferredLocales.isNotEmpty)
                        DropdownButton<String>(
                          value: _selectedLocaleId,
                          hint: const Text('Speech language'),
                          onChanged: _speechSessionActive
                              ? null
                              : (localeId) {
                                  if (localeId != null) {
                                    setState(
                                      () => _selectedLocaleId = localeId,
                                    );
                                  }
                                },
                          items: [
                            for (final locale in _preferredLocales)
                              DropdownMenuItem(
                                value: locale.localeId,
                                child: Text(
                                  locale.localeId.toLowerCase() == 'en-in'
                                      ? 'English (India)'
                                      : 'Hindi',
                                ),
                              ),
                          ],
                        ),
                      FilledButton.icon(
                        onPressed:
                            _isPreparingSpeech ||
                                _speechSessionActive ||
                                _isGenerating
                            ? null
                            : _generateReport,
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
                  if (_recognizedWords.isNotEmpty) ...[
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      'Heard so far: $_recognizedWords',
                      style: textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                  if (_voiceMessage != null) ...[
                    const SizedBox(height: AppSpacing.sm),
                    Semantics(
                      liveRegion: true,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            _voiceMessageIsError
                                ? Icons.error_outline_rounded
                                : Icons.info_outline_rounded,
                            size: 18,
                            color: _voiceMessageIsError
                                ? colors.error
                                : colors.secondary,
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Expanded(
                            child: Text(
                              _voiceMessage!,
                              style: textTheme.bodySmall?.copyWith(
                                color: _voiceMessageIsError
                                    ? colors.error
                                    : colors.onSurfaceVariant,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    'Speech is handled by your browser and may use its '
                    'recognition provider. HandoverAI does not receive or '
                    'store audio.',
                    style: textTheme.bodySmall?.copyWith(
                      color: palette.textMuted,
                    ),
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
          decoration: InputDecoration(
            hintText: 'e.g. Maya Patel',
            prefixIcon: Icon(
              Icons.person_outline_rounded,
              size: 20,
              color: AppThemePalette.of(context).textMuted,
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
            decoration: InputDecoration(
              prefixIcon: Icon(
                Icons.calendar_today_outlined,
                size: 18,
                color: AppThemePalette.of(context).textMuted,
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
          decoration: InputDecoration(
            prefixIcon: Icon(
              Icons.schedule_rounded,
              size: 19,
              color: AppThemePalette.of(context).textMuted,
            ),
          ),
          dropdownColor: AppThemePalette.of(context).elevatedSurface,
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
