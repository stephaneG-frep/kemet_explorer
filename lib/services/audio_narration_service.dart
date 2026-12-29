import 'package:flutter/foundation.dart';
import 'package:flutter_tts/flutter_tts.dart';

class AudioNarrationService {
  AudioNarrationService._();

  static final AudioNarrationService instance = AudioNarrationService._();
  final FlutterTts _tts = FlutterTts();
  final ValueNotifier<bool> _speaking = ValueNotifier(false);
  bool _configured = false;

  ValueListenable<bool> get speaking => _speaking;

  Future<void> _configure() async {
    if (_configured) return;
    _tts.setCompletionHandler(() => _speaking.value = false);
    _tts.setCancelHandler(() => _speaking.value = false);
    _tts.setErrorHandler((_) => _speaking.value = false);
    await _tts.setLanguage('fr-FR');
    await _tts.setSpeechRate(0.46);
    await _tts.setPitch(1.0);
    _configured = true;
  }

  /// Renvoie false si la synthèse vocale n'est pas disponible sur l'appareil.
  Future<bool> speak(String text) async {
    _speaking.value = true;
    try {
      await _configure();
      // L'utilisateur a pu arrêter ou quitter la fiche entre-temps.
      if (!_speaking.value) return true;
      await _tts.speak(text);
      return true;
    } catch (_) {
      _speaking.value = false;
      return false;
    }
  }

  Future<void> stop() async {
    if (!_speaking.value) return;
    _speaking.value = false;
    try {
      await _tts.stop();
    } catch (_) {
      // Synthèse vocale absente: il n'y a rien à arrêter.
    }
  }
}
