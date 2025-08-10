// services/tts_service.dart
import 'package:flutter_tts/flutter_tts.dart';
import 'package:flutter/services.dart';

class TTSService {
  static final TTSService _instance = TTSService._internal();
  factory TTSService() => _instance;
  TTSService._internal();

  late FlutterTts _flutterTts;
  bool _isInitialized = false;

  Future<void> initialize() async {
    if (_isInitialized) return;
    
    _flutterTts = FlutterTts();
    
    await _flutterTts.setLanguage("en-US");
    await _flutterTts.setSpeechRate(0.5);
    await _flutterTts.setVolume(1.0);
    await _flutterTts.setPitch(1.2);
    
    // Use a more child-friendly voice if available
    var voices = await _flutterTts.getVoices;
    for (var voice in voices) {
      if (voice['name'].toString().toLowerCase().contains('female') ||
          voice['name'].toString().toLowerCase().contains('child')) {
        await _flutterTts.setVoice(voice);
        break;
      }
    }
    
    _isInitialized = true;
  }

  Future<void> speakLetter(String letter) async {
    await initialize();
    HapticFeedback.lightImpact();
    
    // Speak the letter with phonetic pronunciation
    String textToSpeak = "$letter for ${_getWordForLetter(letter)}";
    await _flutterTts.speak(textToSpeak);
  }

  Future<void> speakNumber(int number) async {
    await initialize();
    HapticFeedback.mediumImpact();
    
    // Speak the number with counting context
    String textToSpeak = "Number $number";
    await _flutterTts.speak(textToSpeak);
  }

  Future<void> speakText(String text) async {
    await initialize();
    await _flutterTts.speak(text);
  }

  String _getWordForLetter(String letter) {
    const Map<String, String> letterWords = {
      'A': 'Apple', 'B': 'Ball', 'C': 'Cat', 'D': 'Dog', 'E': 'Elephant',
      'F': 'Fish', 'G': 'Goat', 'H': 'House', 'I': 'Ice cream', 'J': 'Juice',
      'K': 'Kite', 'L': 'Lion', 'M': 'Monkey', 'N': 'Nose', 'O': 'Orange',
      'P': 'Parrot', 'Q': 'Queen', 'R': 'Rabbit', 'S': 'Sun', 'T': 'Tiger',
      'U': 'Umbrella', 'V': 'Van', 'W': 'Water', 'X': 'Xylophone', 'Y': 'Yellow', 'Z': 'Zebra'
    };
    return letterWords[letter] ?? letter;
  }

  Future<void> stop() async {
    if (_isInitialized) {
      await _flutterTts.stop();
    }
  }

  void dispose() {
    _flutterTts.stop();
  }
}
