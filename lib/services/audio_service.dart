import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:just_audio/just_audio.dart';
import '../models/spiritual_models.dart';

class AudioService {
  AudioService._();
  static final AudioService instance = AudioService._();

  AudioPlayer? _player;
  final ValueNotifier<bool> playing = ValueNotifier<bool>(false);
  final ValueNotifier<String?> activeItemId = ValueNotifier<String?>(null);
  final ValueNotifier<String?> loadingItemId = ValueNotifier<String?>(null);
  StreamSubscription<PlayerState>? _sub;

  AudioPlayer _ensurePlayer() {
    if (_player != null) return _player!;
    final p = AudioPlayer();
    _sub = p.playerStateStream.listen((state) {
      final isDone = state.processingState == ProcessingState.completed;
      playing.value = state.playing && !isDone;
      if (isDone) {
        activeItemId.value = null;
      }
    });
    _player = p;
    return p;
  }

  /// Streams verified HTTPS ayah MP3s from EveryAyah.com for the selected Qari.
  Future<void> playRuqyahItem({
    required RuqyahItem item,
    required QariOption qari,
    required int repeatCount,
  }) async {
    if (item.surah == null || item.ayahs.isEmpty) {
      throw StateError('No audio available for this prophetic dua.');
    }
    loadingItemId.value = item.id;
    try {
      final p = _ensurePlayer();
      await p.stop();
      final sources = <AudioSource>[];
      for (var r = 0; r < repeatCount; r++) {
        for (final ayah in item.ayahs) {
          sources.add(
            AudioSource.uri(Uri.parse(qari.ayahUrl(item.surah!, ayah))),
          );
        }
      }
      final playlist = ConcatenatingAudioSource(children: sources);
      await p.setAudioSource(playlist);
      activeItemId.value = item.id;
      playing.value = true;
      await p.play();
    } catch (e) {
      activeItemId.value = null;
      playing.value = false;
      rethrow;
    } finally {
      loadingItemId.value = null;
    }
  }

  Future<void> stop() async {
    loadingItemId.value = null;
    activeItemId.value = null;
    playing.value = false;
    final p = _player;
    if (p != null) {
      await p.stop();
    }
  }

  void dispose() {
    _sub?.cancel();
    _player?.dispose();
    _player = null;
  }
}
