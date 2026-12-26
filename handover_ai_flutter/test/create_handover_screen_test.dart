import 'dart:async';

// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:handover_ai/screens/create_handover_screen.dart';
import 'package:handover_ai/services/speech_recognition.dart';
import 'package:handover_ai/state/handover_store.dart';

void main() {
  testWidgets('dictation appends on stop and cancellation discards speech', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1280, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final recognition = _FakeSpeechRecognition();

    await tester.pumpWidget(
      MaterialApp(
        home: CreateHandoverScreen(
          store: HandoverStore(),
          speechRecognition: recognition,
          onReportCreated: (_) {},
        ),
      ),
    );

    final notesField = find.byType(TextFormField).last;
    await tester.enterText(notesField, 'Existing typed note');
    await tester.ensureVisible(find.text('Start voice note'));
    await tester.tap(find.text('Start voice note'));
    await tester.pumpAndSettle();

    recognition.emitResult('A new spoken note');
    await tester.pump();
    expect(
      tester.widget<TextFormField>(notesField).controller!.text,
      'Existing typed note',
    );

    await tester.tap(find.text('Stop dictation'));
    await tester.pumpAndSettle();
    expect(
      tester.widget<TextFormField>(notesField).controller!.text,
      'Existing typed note\nA new spoken note\n',
    );

    await tester.tap(find.byType(DropdownButton<String>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Hindi').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Start voice note'));
    await tester.pumpAndSettle();
    expect(recognition.selectedLocaleId, 'hi-IN');
    recognition.emitResult('Discard this phrase');
    await tester.pump();
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(
      tester.widget<TextFormField>(notesField).controller!.text,
      'Existing typed note\nA new spoken note\n',
    );
  });

  testWidgets('unavailable recognition leaves manual notes usable', (
    tester,
  ) async {
    final recognition = _FakeSpeechRecognition()..available = false;

    await tester.pumpWidget(
      MaterialApp(
        home: CreateHandoverScreen(
          store: HandoverStore(),
          speechRecognition: recognition,
          onReportCreated: (_) {},
        ),
      ),
    );

    await tester.ensureVisible(find.text('Start voice note'));
    await tester.tap(find.text('Start voice note'));
    await tester.pumpAndSettle();

    expect(
      find.textContaining('Speech recognition is unavailable'),
      findsOneWidget,
    );
    final notesField = tester.widget<TextFormField>(
      find.byType(TextFormField).last,
    );
    expect(notesField.enabled, isNot(false));
  });

  testWidgets('permission errors are shown and partial speech is preserved', (
    tester,
  ) async {
    final recognition = _FakeSpeechRecognition();

    await tester.pumpWidget(
      MaterialApp(
        home: CreateHandoverScreen(
          store: HandoverStore(),
          speechRecognition: recognition,
          onReportCreated: (_) {},
        ),
      ),
    );

    await tester.ensureVisible(find.text('Start voice note'));
    await tester.tap(find.text('Start voice note'));
    await tester.pumpAndSettle();
    recognition.emitResult('Recognized before permission ended');
    recognition.emitError('not-allowed');
    await tester.pumpAndSettle();

    expect(
      find.textContaining(
        'Microphone or speech-recognition permission was denied',
      ),
      findsOneWidget,
    );
    expect(
      tester
          .widget<TextFormField>(find.byType(TextFormField).last)
          .controller!
          .text,
      'Recognized before permission ended\n',
    );
  });
}

class _FakeSpeechRecognition implements SpeechRecognition {
  bool available = true;
  String? selectedLocaleId;
  void Function(String status)? _onStatus;
  void Function(String error)? _onError;
  void Function(String words)? _onResult;

  @override
  Future<bool> initialize({
    required void Function(String status) onStatus,
    required void Function(String error) onError,
  }) async {
    _onStatus = onStatus;
    _onError = onError;
    return available;
  }

  @override
  Future<List<SpeechLocale>> locales() async => const [
    SpeechLocale(localeId: 'en-IN'),
    SpeechLocale(localeId: 'hi-IN'),
  ];

  @override
  Future<void> listen({
    required String? localeId,
    required void Function(String words) onResult,
  }) async {
    selectedLocaleId = localeId;
    _onResult = onResult;
    _onStatus?.call('listening');
  }

  @override
  Future<void> stop() async {
    _onStatus?.call('notListening');
    Timer(const Duration(milliseconds: 10), () {
      _onResult?.call('A new spoken note');
      _onStatus?.call('done');
    });
  }

  @override
  Future<void> cancel() async {
    _onStatus?.call('notListening');
  }

  void emitResult(String words) => _onResult?.call(words);

  void emitError(String error) => _onError?.call(error);
}
