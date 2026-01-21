import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/router.dart';
import '../../app/theme.dart';
import '../../domain/models/preset.dart';
import '../../state/providers.dart';
import 'widgets/track_tile.dart';
import 'widgets/timer_sheet.dart';

/// Player screen for controlling playback
class PlayerScreen extends ConsumerWidget {
  const PlayerScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final playerState = ref.watch(playerProvider);
    final preset = playerState.currentPreset;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icon(Icons.keyboard_arrow_down_rounded, size: 32),
        ),
        title: Text(preset?.name ?? 'Player'),
        actions: [
          IconButton(
            onPressed: () => _showTimerSheet(context, ref, playerState),
            icon: Stack(
              children: [
                const Icon(Icons.timer_outlined),
                if (playerState.timerMinutes != null)
                  Positioned(
                    right: 0,
                    top: 0,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
      body: preset == null
          ? const _EmptyPlayerView()
          : _PlayerContent(
              preset: preset,
              isPlaying: playerState.isPlaying,
              timerMinutes: playerState.timerMinutes,
            ),
    );
  }

  void _showTimerSheet(
    BuildContext context,
    WidgetRef ref,
    playerState,
  ) {
    TimerSheet.show(
      context,
      currentTimer: playerState.timerMinutes,
      onTimerSelected: (minutes) {
        ref.read(playerProvider.notifier).setTimer(minutes);
      },
    );
  }
}

/// Empty state when no preset is loaded
class _EmptyPlayerView extends StatelessWidget {
  const _EmptyPlayerView();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.music_off_rounded,
            size: 64,
            color: AppColors.textSecondary.withValues(alpha: 0.5),
          ),
          const SizedBox(height: 16),
          const Text(
            'No sounds playing',
            style: TextStyle(
              fontSize: 18,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () => context.go(AppRoutes.library),
            icon: const Icon(Icons.add_rounded),
            label: const Text('Add Sounds'),
          ),
        ],
      ),
    );
  }
}

/// Main player content when a preset is loaded
class _PlayerContent extends ConsumerWidget {
  final Preset preset;
  final bool isPlaying;
  final int? timerMinutes;

  const _PlayerContent({
    required this.preset,
    required this.isPlaying,
    required this.timerMinutes,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      children: [
        // Timer indicator
        if (timerMinutes != null)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            color: AppColors.primary.withValues(alpha: 0.1),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.timer_rounded,
                  size: 16,
                  color: AppColors.primary,
                ),
                const SizedBox(width: 8),
                Text(
                  'Timer: $timerMinutes min',
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.primary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),

        // Track list
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: preset.tracks.length,
            itemBuilder: (context, index) {
              final track = preset.tracks[index];
              return TrackTile(
                track: track,
                onRemove: () {
                  ref.read(playerProvider.notifier).removeTrack(track.id);
                },
                onVolumeChanged: (volume) {
                  ref.read(playerProvider.notifier).setTrackVolume(
                        track.id,
                        volume,
                      );
                },
              );
            },
          ),
        ),

        // Bottom controls
        SafeArea(
          child: Container(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                // Add sound button
                if (preset.canAddTrack)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: OutlinedButton.icon(
                      onPressed: () => _goToLibrary(context, ref),
                      icon: const Icon(Icons.add_rounded),
                      label: const Text('Add Sound'),
                    ),
                  ),

                // Play/Pause button
                _PlayPauseButton(
                  isPlaying: isPlaying,
                  onPressed: () {
                    ref.read(playerProvider.notifier).togglePlay();
                  },
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  void _goToLibrary(BuildContext context, WidgetRef ref) {
    // Set library tab index
    ref.read(currentTabIndexProvider.notifier).state = 2;
    context.go(AppRoutes.library);
  }
}

/// Large play/pause button
class _PlayPauseButton extends StatelessWidget {
  final bool isPlaying;
  final VoidCallback onPressed;

  const _PlayPauseButton({
    required this.isPlaying,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: 80,
        height: 80,
        decoration: BoxDecoration(
          color: AppColors.primary,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.3),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Icon(
          isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
          color: Colors.white,
          size: 40,
        ),
      ),
    );
  }
}
