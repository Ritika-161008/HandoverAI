
import 'package:flutter/foundation.dart';
import 'package:speech_to_text/speech_to_text.dart' as speech;

class SpeechLocale {
  const SpeechLocale({required this.localeId});

  final String localeId;
}

abstract interface class SpeechRecognition {
    
  Future<bool> initialize({
    required void Function(String status) onStatus,
    required void Function(String error) onError,
  });

  Future<List<SpeechLocale>> locales();

  Future<void> listen({
    required String? localeId,
    required void Function(String words) onResult,
  });

  Future<void> stop();

  Future<void> cancel();
}

class BrowserSpeechRecognition implements SpeechRecognition {
  final speech.SpeechToText _speechToText = speech.SpeechToText();

  @override
  Future<bool> initialize({
    required void Function(String status) onStatus,
    required void Function(String error) onError,
  }) {
    return _speechToText.initialize(
      onStatus: onStatus,
      onError: (error) => onError(error.errorMsg),
    );
  }

  @override
  Future<List<SpeechLocale>> locales() async {
    if (kIsWeb) {
      // Web Speech does not expose a reliable list of provider locales.
      return const [
        SpeechLocale(localeId: 'en-IN'),
        SpeechLocale(localeId: 'hi-IN'),
      ];
    }
    final locales = await _speechToText.locales();
    return locales
        .map((locale) => SpeechLocale(localeId: locale.localeId))
        .toList(growable: false);
  }

  @override
  Future<void> listen({
    required String? localeId,
    required void Function(String words) onResult,
  }) async {
    await _speechToText.listen(
      onResult: (result) => onResult(result.recognizedWords),
      listenOptions: speech.SpeechListenOptions(
        localeId: localeId,
        listenMode: speech.ListenMode.dictation,
        cancelOnError: true,
      ),
    );
  }

  @override
  Future<void> stop() => _speechToText.stop();

  @override
  Future<void> cancel() => _speechToText.cancel();
}
