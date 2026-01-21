import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/models/preset.dart';
import '../domain/models/track.dart';

/// Player state
class PlayerState {
  final Preset? currentPreset;
  final bool isPlaying;
  final int? timerMinutes;

  const PlayerState({
    this.currentPreset,
    this.isPlaying = false,
    this.timerMinutes,
  });

  PlayerState copyWith({
    Preset? currentPreset,
    bool? isPlaying,
    int? timerMinutes,
    bool clearPreset = false,
    bool clearTimer = false,
  }) {
    return PlayerState(
      currentPreset: clearPreset ? null : (currentPreset ?? this.currentPreset),
      isPlaying: isPlaying ?? this.isPlaying,
      timerMinutes: clearTimer ? null : (timerMinutes ?? this.timerMinutes),
    );
  }

  /// Get track IDs currently in the preset
  Set<String> get trackIds =>
      currentPreset?.tracks.map((t) => t.id).toSet() ?? {};

  /// Check if a track is in current preset
  bool hasTrack(String trackId) => trackIds.contains(trackId);
}

/// Player controller notifier
class PlayerController extends StateNotifier<PlayerState> {
  PlayerController() : super(const PlayerState());

  /// Start playing a preset
  void startPreset(Preset preset) {
    state = PlayerState(
      currentPreset: preset,
      isPlaying: true,
      timerMinutes: state.timerMinutes,
    );
  }

  /// Toggle play/pause
  void togglePlay() {
    if (state.currentPreset == null) return;
    state = state.copyWith(isPlaying: !state.isPlaying);
  }

  /// Set timer (null = OFF)
  void setTimer(int? minutes) {
    if (minutes == null) {
      state = state.copyWith(clearTimer: true);
    } else {
      state = state.copyWith(timerMinutes: minutes);
    }
  }

  /// Add a track to current preset
  /// Returns false if max tracks reached
  bool addTrack(Track track) {
    final preset = state.currentPreset;
    if (preset == null) {
      // Create a new preset with this track
      state = state.copyWith(
        currentPreset: Preset(
          id: 'custom_${DateTime.now().millisecondsSinceEpoch}',
          name: 'Custom Mix',
          tracks: [track],
        ),
        isPlaying: true,
      );
      return true;
    }

    if (!preset.canAddTrack) {
      return false;
    }

    // Check if track already exists
    if (preset.tracks.any((t) => t.id == track.id)) {
      return true;
    }

    final updatedTracks = [...preset.tracks, track];
    state = state.copyWith(
      currentPreset: preset.copyWith(tracks: updatedTracks),
    );
    return true;
  }

  /// Remove a track from current preset
  void removeTrack(String trackId) {
    final preset = state.currentPreset;
    if (preset == null) return;

    final updatedTracks =
        preset.tracks.where((t) => t.id != trackId).toList();

    if (updatedTracks.isEmpty) {
      state = state.copyWith(clearPreset: true, isPlaying: false);
    } else {
      state = state.copyWith(
        currentPreset: preset.copyWith(tracks: updatedTracks),
      );
    }
  }

  /// Set volume for a specific track
  void setTrackVolume(String trackId, double volume) {
    final preset = state.currentPreset;
    if (preset == null) return;

    final updatedTracks = preset.tracks.map((t) {
      if (t.id == trackId) {
        return t.copyWith(volume: volume.clamp(0.0, 1.0));
      }
      return t;
    }).toList();

    state = state.copyWith(
      currentPreset: preset.copyWith(tracks: updatedTracks),
    );
  }

  /// Stop playback and clear preset
  void stop() {
    state = const PlayerState();
  }
}
