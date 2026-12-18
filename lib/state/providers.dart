import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/mock/mock_presets.dart';
import '../domain/models/preset.dart';
import '../domain/models/track.dart';
import '../services/audio_service.dart';
import 'player_controller.dart';

/// Main player state provider
final playerProvider =
    StateNotifierProvider<PlayerController, PlayerState>((ref) {
  final audioService = ref.watch(audioServiceProvider);
  return PlayerController(audioService);
});

/// Preset management state
class PresetState {
  final List<Preset> builtInPresets;
  final List<Preset> userPresets;

  const PresetState({
    this.builtInPresets = const [],
    this.userPresets = const [],
  });

  List<Preset> get allPresets => [...builtInPresets, ...userPresets];

  PresetState copyWith({
    List<Preset>? builtInPresets,
    List<Preset>? userPresets,
  }) {
    return PresetState(
      builtInPresets: builtInPresets ?? this.builtInPresets,
      userPresets: userPresets ?? this.userPresets,
    );
  }
}

class PresetController extends StateNotifier<PresetState> {
  PresetController()
      : super(const PresetState(
          builtInPresets: MockPresets.builtInPresets,
          userPresets: [],
        ));

  /// Save current mix as a new preset
  void savePreset(String name, List<Track> tracks) {
    final newPreset = Preset(
      id: 'user_${DateTime.now().millisecondsSinceEpoch}',
      name: name,
      tracks: tracks,
      isBuiltIn: false,
    );
    state = state.copyWith(
      userPresets: [...state.userPresets, newPreset],
    );
  }

  /// Delete a user preset
  void deletePreset(String presetId) {
    state = state.copyWith(
      userPresets: state.userPresets.where((p) => p.id != presetId).toList(),
    );
  }

  /// Update any preset (built-in or user)
  void updatePreset(String presetId, String name, List<Track> tracks) {
    // Check if it's a built-in preset
    final isBuiltIn = state.builtInPresets.any((p) => p.id == presetId);

    if (isBuiltIn) {
      state = state.copyWith(
        builtInPresets: state.builtInPresets.map((p) {
          if (p.id == presetId) {
            return p.copyWith(name: name, tracks: tracks);
          }
          return p;
        }).toList(),
      );
    } else {
      state = state.copyWith(
        userPresets: state.userPresets.map((p) {
          if (p.id == presetId) {
            return p.copyWith(name: name, tracks: tracks);
          }
          return p;
        }).toList(),
      );
    }
  }
}

final presetProvider =
    StateNotifierProvider<PresetController, PresetState>((ref) {
  return PresetController();
});

/// Settings state (dummy for MVP)
class SettingsState {
  final bool autoLoadLastPreset;
  final bool pauseOnUnplug;
  final bool timerStopsPlayback;

  const SettingsState({
    this.autoLoadLastPreset = true,
    this.pauseOnUnplug = true,
    this.timerStopsPlayback = true,
  });

  SettingsState copyWith({
    bool? autoLoadLastPreset,
    bool? pauseOnUnplug,
    bool? timerStopsPlayback,
  }) {
    return SettingsState(
      autoLoadLastPreset: autoLoadLastPreset ?? this.autoLoadLastPreset,
      pauseOnUnplug: pauseOnUnplug ?? this.pauseOnUnplug,
      timerStopsPlayback: timerStopsPlayback ?? this.timerStopsPlayback,
    );
  }
}

class SettingsController extends StateNotifier<SettingsState> {
  SettingsController() : super(const SettingsState());

  void setAutoLoadLastPreset(bool value) {
    state = state.copyWith(autoLoadLastPreset: value);
  }

  void setPauseOnUnplug(bool value) {
    state = state.copyWith(pauseOnUnplug: value);
  }

  void setTimerStopsPlayback(bool value) {
    state = state.copyWith(timerStopsPlayback: value);
  }
}

final settingsProvider =
    StateNotifierProvider<SettingsController, SettingsState>((ref) {
  return SettingsController();
});

/// Current tab index for shell
final currentTabIndexProvider = StateProvider<int>((ref) => 0);
