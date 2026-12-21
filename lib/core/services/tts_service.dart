import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class TtsService {
  final FlutterTts _tts = FlutterTts();

  Future<void> speak(BuildContext context, String latin) async {
    try {
      await _tts.stop();
      final language = await _tts.setLanguage('id-ID');
      if (language != 1 || await _tts.speak(latin) != 1) {
        throw StateError('Mesin suara bahasa Indonesia tidak tersedia');
      }
    } catch (error, stackTrace) {
      FlutterError.reportError(
        FlutterErrorDetails(
          exception: error,
          stack: stackTrace,
          library: 'tts_service',
          context: ErrorDescription('speaking "$latin"'),
        ),
      );
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Suara belum tersedia. Periksa pengaturan teks ke ucapan bahasa Indonesia.',
          ),
        ),
      );
    }
  }
}
