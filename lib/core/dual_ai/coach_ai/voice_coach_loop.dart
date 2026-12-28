import 'package:flutter/foundation.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:speech_to_text/speech_to_text.dart';

import '../../models/enums.dart';

/// Hands-free TTS + STT voice coach loop supporting English, Hindi, and Hinglish.
class VoiceCoachLoop {
  final FlutterTts _tts = FlutterTts();
  final SpeechToText _stt = SpeechToText();

  bool _ttsReady = false;
  bool _sttReady = false;
  bool enabled = true;

  Future<void> initialize(AppLanguage language) async {
    try {
      await _tts.setLanguage(language.ttsLocale);
      await _tts.setSpeechRate(0.52);
      await _tts.setPitch(1.0);
      _ttsReady = true;
    } catch (e) {
      debugPrint('[VoiceCoachLoop] TTS init fallback: $e');
      _ttsReady = false;
    }
  }

  Future<void> speak(String text, AppLanguage language) async {
    if (!enabled) return;
    if (!_ttsReady) await initialize(language);
    try {
      await _tts.setLanguage(language.ttsLocale);
      await _tts.stop();
      await _tts.speak(text);
    } catch (e) {
      debugPrint('[VoiceCoachLoop] TTS speak skipped: $e');
    }
  }

  Future<bool> listenOnce({
    required AppLanguage language,
    required void Function(String recognizedText) onResult,
  }) async {
    try {
      if (!_sttReady) {
        _sttReady = await _stt.initialize();
      }
      if (!_sttReady) return false;
      await _stt.listen(
        listenOptions: SpeechListenOptions(localeId: language.ttsLocale),
        onResult: (res) {
          if (res.finalResult) {
            onResult(res.recognizedWords);
          }
        },
      );
      return true;
    } catch (e) {
      debugPrint('[VoiceCoachLoop] STT skipped: $e');
      return false;
    }
  }

  Future<void> stopListening() async {
    try {
      await _stt.stop();
    } catch (_) {}
  }

  Future<void> stopSpeaking() async {
    try {
      await _tts.stop();
    } catch (_) {}
  }

  void dispose() {
    stopSpeaking();
    stopListening();
  }
}
