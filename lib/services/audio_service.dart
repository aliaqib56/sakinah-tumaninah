import 'package:just_audio/just_audio.dart';
import '../models/spiritual_models.dart';

class AudioService {
  AudioService._();
  static final AudioService instance = AudioService._();

  final AudioPlayer player = AudioPlayer();
  String? currentItemId;

  /// Streams verified HTTPS ayah MP3s from EveryAyah.com for the selected Qari.
  Future<void> playRuqyahItem({
    required RuqyahItem item,
    required QariOption qari,
    required int repeatCount,
  }) async {
    if (item.surah == null || item.ayahs.isEmpty) {
      throw StateError('No audio available for this prophetic dua.');
    }
    currentItemId = item.id;
    final sources = <AudioSource>[];
    for (var r = 0; r < repeatCount; r++) {
      for (final ayah in item.ayahs) {
        sources.add(AudioSource.uri(Uri.parse(qari.ayahUrl(item.surah!, ayah))));
      }
    }
    final playlist = ConcatenatingAudioSource(children: sources);
    await player.setAudioSource(playlist);
    await player.play();
  }

  Future<void> stop() async {
    await player.stop();
    currentItemId = null;
  }

  void dispose() => player.dispose();
}
