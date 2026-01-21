import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'player_controller.dart';

/// Main player state provider
final playerProvider =
    StateNotifierProvider<PlayerController, PlayerState>((ref) {
  return PlayerController();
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
