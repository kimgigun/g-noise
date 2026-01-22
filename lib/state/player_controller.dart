import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/models/preset.dart';
import '../domain/models/track.dart';

/// Player state
class PlayerState {
  final Preset? currentPreset;
  final Preset? originalPreset; // Original preset before modifications
  final bool isPlaying;
  final int? timerMinutes;

  const PlayerState({
    this.currentPreset,
    this.originalPreset,
    this.isPlaying = false,
    this.timerMinutes,
  });

  PlayerState copyWith({
    Preset? currentPreset,
    Preset? originalPreset,
    bool? isPlaying,
    int? timerMinutes,
    bool clearPreset = false,
    bool clearTimer = false,
    bool clearOriginal = false,
  }) {
    return PlayerState(
      currentPreset: clearPreset ? null : (currentPreset ?? this.currentPreset),
      originalPreset: clearOriginal ? null : (originalPreset ?? this.originalPreset),
      isPlaying: isPlaying ?? this.isPlaying,
      timerMinutes: clearTimer ? null : (timerMinutes ?? this.timerMinutes),
    );
  }

  /// Get track IDs currently in the preset
  Set<String> get trackIds =>
      currentPreset?.tracks.map((t) => t.id).toSet() ?? {};

  /// Check if a track is in current preset
  bool hasTrack(String trackId) => trackIds.contains(trackId);

  /// Check if current preset was modified from the original
  bool get isModified {
    if (originalPreset == null || currentPreset == null) return false;
    if (originalPreset!.tracks.length != currentPreset!.tracks.length) return true;

    for (final track in currentPreset!.tracks) {
      final originalTrack = originalPreset!.tracks
          .where((t) => t.id == track.id);
      if (originalTrack.isEmpty) return true;
      if (originalTrack.first.volume != track.volume) return true;
    }
    return false;
  }

  /// Check if we loaded a saved preset (not a custom mix)
  bool get isFromSavedPreset =>
      originalPreset != null && !originalPreset!.id.startsWith('custom_');
}

/// Player controller notifier
class PlayerController extends StateNotifier<PlayerState> {
  PlayerController() : super(const PlayerState());

  /// Start playing a preset
  void startPreset(Preset preset) {
    state = PlayerState(
      currentPreset: preset,
      originalPreset: preset, // Save original for modification tracking
      isPlaying: true,
      timerMinutes: state.timerMinutes,
    );
  }

  /// Clear modification tracking (after save or discard)
  void clearModificationTracking() {
    if (state.currentPreset != null) {
      state = state.copyWith(
        originalPreset: state.currentPreset,
      );
    }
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

  /// Revert to original preset (discard changes)
  void revertToOriginal() {
    if (state.originalPreset != null) {
      state = state.copyWith(
        currentPreset: state.originalPreset,
      );
    }
  }
}
