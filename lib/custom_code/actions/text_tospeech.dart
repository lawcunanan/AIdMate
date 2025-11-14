// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:flutter_tts/flutter_tts.dart';

Future textTospeech(String? text) async {
  // Check if the text is null or empty
  if (text == null || text.isEmpty) {
    return; // If no text is provided, do nothing
  }

  FlutterTts flutterTts = FlutterTts();

  // Set TTS properties
  await flutterTts.setLanguage("en-US");
  await flutterTts.setSpeechRate(0.6);
  await flutterTts.setVolume(1.0);

  // Speak the provided text
  await flutterTts.speak(text);
}
