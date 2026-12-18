import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:just_audio/just_audio.dart';

import '../domain/models/track.dart';

/// Audio service for managing sound playback with gapless looping
class AudioService {
  final Map<String, AudioPlayer> _players = {};

  /// Play a track with seamless looping
  Future<void> playTrack(Track track) async {
    if (track.assetPath == null) return;

    // Stop existing player for this track if any
    await stopTrack(track.id);

    final player = AudioPlayer();
    _players[track.id] = player;

    // Set loop mode for gapless playback
    await player.setLoopMode(LoopMode.one);

    // Set volume
    await player.setVolume(track.volume);

    // Load and play from asset
    await player.setAsset(track.assetPath!);
    await player.play();
  }

  /// Stop a specific track
  Future<void> stopTrack(String trackId) async {
    final player = _players[trackId];
    if (player != null) {
      await player.stop();
      await player.dispose();
      _players.remove(trackId);
    }
  }

  /// Update volume for a track
  Future<void> setTrackVolume(String trackId, double volume) async {
    final player = _players[trackId];
    if (player != null) {
      await player.setVolume(volume.clamp(0.0, 1.0));
    }
  }

  /// Pause all tracks
  Future<void> pauseAll() async {
    for (final player in _players.values) {
      await player.pause();
    }
  }

  /// Resume all tracks
  Future<void> resumeAll() async {
    for (final player in _players.values) {
      await player.play();
    }
  }

  /// Stop all tracks
  Future<void> stopAll() async {
    for (final player in _players.values) {
      await player.stop();
      await player.dispose();
    }
    _players.clear();
  }

  /// Dispose all resources
  Future<void> dispose() async {
    await stopAll();
  }
}

/// Provider for AudioService
final audioServiceProvider = Provider<AudioService>((ref) {
  final service = AudioService();
  ref.onDispose(() => service.dispose());
  return service;
});
