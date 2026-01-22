import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/theme.dart';
import '../../data/mock/mock_library.dart';
import '../../domain/models/preset.dart';
import '../../domain/models/track.dart';
import '../../state/providers.dart';
import '../player/widgets/timer_sheet.dart';
import '../settings/settings_screen.dart';

/// Main mixer screen - single screen app
class MixerScreen extends ConsumerWidget {
  const MixerScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final playerState = ref.watch(playerProvider);
    final presetState = ref.watch(presetProvider);
    final activeTrackIds = playerState.trackIds;

    // Check if current mix matches any preset
    final currentPresetId = playerState.currentPreset?.id;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('G-Noise'),
        actions: [
          IconButton(
            onPressed: () => _openSettings(context),
            icon: const Icon(Icons.settings_rounded),
          ),
        ],
      ),
      body: Column(
        children: [
          // Preset chips
          _PresetChips(
            presets: presetState.allPresets,
            currentPresetId: currentPresetId,
            hasActiveTracks: playerState.currentPreset?.tracks.isNotEmpty ?? false,
            isModified: playerState.isModified,
            onPresetTap: (preset) => _onPresetTap(context, ref, preset),
            onPresetLongPress: (preset) => _showPresetOptions(context, ref, preset),
            onSaveTap: () => _showSaveDialog(context, ref, playerState),
          ),
          // Sound grid
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Noise section
                  const _SectionLabel(label: 'Noise'),
                  const SizedBox(height: 12),
                  _SoundGrid(
                    tracks: MockLibrary.noiseTracks,
                    activeTrackIds: activeTrackIds,
                    playerState: playerState,
                    onToggle: (track) => _toggleTrack(context, ref, track),
                    onVolumeChanged: (trackId, volume) {
                      ref.read(playerProvider.notifier).setTrackVolume(trackId, volume);
                    },
                  ),
                  const SizedBox(height: 24),
                  // Ambience section
                  const _SectionLabel(label: 'Ambience'),
                  const SizedBox(height: 12),
                  _SoundGrid(
                    tracks: MockLibrary.ambienceTracks,
                    activeTrackIds: activeTrackIds,
                    playerState: playerState,
                    onToggle: (track) => _toggleTrack(context, ref, track),
                    onVolumeChanged: (trackId, volume) {
                      ref.read(playerProvider.notifier).setTrackVolume(trackId, volume);
                    },
                  ),
                ],
              ),
            ),
          ),
          // Bottom control bar
          _BottomControlBar(
            playerState: playerState,
            onPlayPause: () => ref.read(playerProvider.notifier).togglePlay(),
            onTimerTap: () => _showTimerSheet(context, ref, playerState),
            onStopTap: () => ref.read(playerProvider.notifier).stop(),
          ),
        ],
      ),
    );
  }

  void _onPresetTap(BuildContext context, WidgetRef ref, Preset preset) {
    final playerState = ref.read(playerProvider);

    // Check if current preset was modified
    if (playerState.isModified && playerState.isFromSavedPreset) {
      _showModificationDialog(
        context,
        ref,
        playerState,
        onDiscard: () => ref.read(playerProvider.notifier).startPreset(preset),
      );
    } else {
      ref.read(playerProvider.notifier).startPreset(preset);
    }
  }

  void _showModificationDialog(
    BuildContext context,
    WidgetRef ref,
    playerState, {
    required VoidCallback onDiscard,
  }) {
    final originalPreset = playerState.originalPreset;
    final isUserPreset = originalPreset != null && !originalPreset.isBuiltIn;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: const Text('Save changes?'),
        content: Text(
          isUserPreset
              ? 'You modified "${originalPreset.name}". Save changes?'
              : 'You modified the preset. Save as new preset?',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              onDiscard();
            },
            child: const Text('Discard'),
          ),
          if (isUserPreset)
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                // Update existing preset
                ref.read(presetProvider.notifier).updatePreset(
                  originalPreset.id,
                  originalPreset.name,
                  List<Track>.from(playerState.currentPreset!.tracks),
                );
                ref.read(playerProvider.notifier).clearModificationTracking();
                onDiscard();
              },
              child: const Text('Update'),
            ),
          FilledButton(
            onPressed: () {
              Navigator.pop(context);
              _showSaveAsNewDialog(context, ref, playerState, onDiscard);
            },
            child: const Text('Save as New'),
          ),
        ],
      ),
    );
  }

  void _showSaveAsNewDialog(
    BuildContext context,
    WidgetRef ref,
    playerState,
    VoidCallback onComplete,
  ) {
    final controller = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: const Text('Save as New Preset'),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(
            hintText: 'Preset name',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              onComplete();
            },
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              final name = controller.text.trim();
              if (name.isNotEmpty) {
                ref.read(presetProvider.notifier).savePreset(
                  name,
                  List<Track>.from(playerState.currentPreset!.tracks),
                );
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Preset "$name" saved'),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
                onComplete();
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _showPresetOptions(BuildContext context, WidgetRef ref, Preset preset) {
    if (preset.isBuiltIn) return; // Built-in presets cannot be deleted

    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 8),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.textSecondary.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              preset.name,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '${preset.tracks.length} sounds',
              style: const TextStyle(
                fontSize: 14,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 16),
            ListTile(
              leading: const Icon(Icons.delete_outline_rounded, color: Colors.red),
              title: const Text('Delete Preset', style: TextStyle(color: Colors.red)),
              onTap: () {
                Navigator.pop(context);
                ref.read(presetProvider.notifier).deletePreset(preset.id);
              },
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  void _showSaveDialog(BuildContext context, WidgetRef ref, playerState) {
    final tracks = playerState.currentPreset?.tracks ?? [];
    if (tracks.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Select sounds first to save as preset'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    final controller = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: const Text('Save Preset'),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(
            hintText: 'Preset name',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              final name = controller.text.trim();
              if (name.isNotEmpty) {
                ref.read(presetProvider.notifier).savePreset(
                  name,
                  List<Track>.from(tracks),
                );
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Preset "$name" saved'),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _toggleTrack(BuildContext context, WidgetRef ref, Track track) {
    final playerState = ref.read(playerProvider);

    if (playerState.hasTrack(track.id)) {
      // Remove track
      ref.read(playerProvider.notifier).removeTrack(track.id);
    } else {
      // Add track
      final success = ref.read(playerProvider.notifier).addTrack(track);
      if (!success) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Maximum $maxTracksPerPreset sounds allowed'),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

  void _showTimerSheet(BuildContext context, WidgetRef ref, playerState) {
    TimerSheet.show(
      context,
      currentTimer: playerState.timerMinutes,
      onTimerSelected: (minutes) {
        ref.read(playerProvider.notifier).setTimer(minutes);
      },
    );
  }

  void _openSettings(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const SettingsScreen(),
      ),
    );
  }
}

/// Preset chips row
class _PresetChips extends StatelessWidget {
  final List<Preset> presets;
  final String? currentPresetId;
  final bool hasActiveTracks;
  final bool isModified;
  final void Function(Preset) onPresetTap;
  final void Function(Preset) onPresetLongPress;
  final VoidCallback onSaveTap;

  const _PresetChips({
    required this.presets,
    required this.currentPresetId,
    required this.hasActiveTracks,
    required this.isModified,
    required this.onPresetTap,
    required this.onPresetLongPress,
    required this.onSaveTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border(
          bottom: BorderSide(
            color: AppColors.surfaceLight.withValues(alpha: 0.5),
          ),
        ),
      ),
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        children: [
          // Preset chips
          ...presets.map((preset) {
            final isSelected = preset.id == currentPresetId;
            final showModified = isSelected && isModified;
            return Padding(
              padding: const EdgeInsets.only(right: 8),
              child: GestureDetector(
                onTap: () => onPresetTap(preset),
                onLongPress: () => onPresetLongPress(preset),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.primary : AppColors.surfaceLight,
                    borderRadius: BorderRadius.circular(20),
                    border: isSelected
                        ? Border.all(color: AppColors.primary, width: 2)
                        : null,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (!preset.isBuiltIn)
                        Padding(
                          padding: const EdgeInsets.only(right: 4),
                          child: Icon(
                            Icons.person_rounded,
                            size: 14,
                            color: isSelected ? Colors.white : AppColors.textSecondary,
                          ),
                        ),
                      Text(
                        preset.name + (showModified ? ' *' : ''),
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: isSelected ? Colors.white : AppColors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
          // Save button
          GestureDetector(
            onTap: onSaveTap,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: hasActiveTracks
                    ? AppColors.primary.withValues(alpha: 0.15)
                    : AppColors.surfaceLight.withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: hasActiveTracks
                      ? AppColors.primary.withValues(alpha: 0.5)
                      : AppColors.surfaceLight,
                  width: 1,
                  style: BorderStyle.solid,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.add_rounded,
                    size: 16,
                    color: hasActiveTracks ? AppColors.primary : AppColors.textSecondary,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    'Save',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: hasActiveTracks ? AppColors.primary : AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Section label
class _SectionLabel extends StatelessWidget {
  final String label;

  const _SectionLabel({required this.label});

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: AppColors.textSecondary,
        letterSpacing: 1,
      ),
    );
  }
}

/// Grid of sound tiles
class _SoundGrid extends StatelessWidget {
  final List<Track> tracks;
  final Set<String> activeTrackIds;
  final dynamic playerState;
  final void Function(Track) onToggle;
  final void Function(String, double) onVolumeChanged;

  const _SoundGrid({
    required this.tracks,
    required this.activeTrackIds,
    required this.playerState,
    required this.onToggle,
    required this.onVolumeChanged,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.75,
      ),
      itemCount: tracks.length,
      itemBuilder: (context, index) {
        final track = tracks[index];
        final isActive = activeTrackIds.contains(track.id);

        // Get volume from current preset if active
        double volume = 0.5;
        if (isActive && playerState.currentPreset != null) {
          final matchingTracks = playerState.currentPreset!.tracks
              .where((t) => t.id == track.id);
          if (matchingTracks.isNotEmpty) {
            volume = matchingTracks.first.volume;
          }
        }

        return _SoundTile(
          track: track,
          isActive: isActive,
          volume: volume,
          onTap: () => onToggle(track),
          onVolumeChanged: (v) => onVolumeChanged(track.id, v),
        );
      },
    );
  }
}

/// Single sound tile with icon and optional volume slider
class _SoundTile extends StatelessWidget {
  final Track track;
  final bool isActive;
  final double volume;
  final VoidCallback onTap;
  final void Function(double) onVolumeChanged;

  const _SoundTile({
    required this.track,
    required this.isActive,
    required this.volume,
    required this.onTap,
    required this.onVolumeChanged,
  });

  IconData _getTrackIcon() {
    switch (track.id) {
      case 'white_noise':
        return Icons.blur_on_rounded;
      case 'pink_noise':
        return Icons.blur_circular_rounded;
      case 'brown_noise':
        return Icons.waves_rounded;
      case 'rain':
        return Icons.water_drop_rounded;
      case 'wind':
        return Icons.air_rounded;
      case 'waves':
        return Icons.beach_access_rounded;
      case 'forest':
        return Icons.forest_rounded;
      case 'fire':
        return Icons.local_fire_department_rounded;
      case 'cafe':
        return Icons.coffee_rounded;
      case 'train':
        return Icons.train_rounded;
      case 'fan':
        return Icons.mode_fan_off_rounded;
      case 'city':
        return Icons.location_city_rounded;
      case 'keyboard':
        return Icons.keyboard_rounded;
      default:
        return Icons.music_note_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: isActive ? AppColors.primary : AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: isActive
              ? Border.all(color: AppColors.primary, width: 2)
              : null,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              _getTrackIcon(),
              color: isActive ? Colors.white : AppColors.textSecondary,
              size: 32,
            ),
            const SizedBox(height: 6),
            Text(
              track.name,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w500,
                color: isActive ? Colors.white : AppColors.textPrimary,
              ),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            if (isActive) ...[
              const SizedBox(height: 8),
              SizedBox(
                height: 20,
                child: SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    trackHeight: 3,
                    thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
                    overlayShape: const RoundSliderOverlayShape(overlayRadius: 12),
                    activeTrackColor: Colors.white,
                    inactiveTrackColor: Colors.white.withValues(alpha: 0.3),
                    thumbColor: Colors.white,
                  ),
                  child: Slider(
                    value: volume,
                    onChanged: onVolumeChanged,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Bottom control bar
class _BottomControlBar extends StatelessWidget {
  final dynamic playerState;
  final VoidCallback onPlayPause;
  final VoidCallback onTimerTap;
  final VoidCallback onStopTap;

  const _BottomControlBar({
    required this.playerState,
    required this.onPlayPause,
    required this.onTimerTap,
    required this.onStopTap,
  });

  @override
  Widget build(BuildContext context) {
    final hasActiveSounds = playerState.currentPreset != null &&
        playerState.currentPreset!.tracks.isNotEmpty;
    final isPlaying = playerState.isPlaying;
    final timerMinutes = playerState.timerMinutes;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Active sounds count
            if (hasActiveSounds)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Text(
                  '${playerState.currentPreset!.tracks.length} sound${playerState.currentPreset!.tracks.length > 1 ? 's' : ''} active',
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
            // Control buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // Stop button
                _ControlButton(
                  icon: Icons.stop_rounded,
                  label: 'Stop',
                  isActive: false,
                  enabled: hasActiveSounds,
                  onTap: hasActiveSounds ? onStopTap : null,
                ),
                // Play/Pause button (large)
                GestureDetector(
                  onTap: hasActiveSounds ? onPlayPause : null,
                  child: Container(
                    width: 72,
                    height: 72,
                    decoration: BoxDecoration(
                      color: hasActiveSounds
                          ? AppColors.primary
                          : AppColors.surfaceLight,
                      shape: BoxShape.circle,
                      boxShadow: hasActiveSounds
                          ? [
                              BoxShadow(
                                color: AppColors.primary.withValues(alpha: 0.4),
                                blurRadius: 16,
                                offset: const Offset(0, 4),
                              ),
                            ]
                          : null,
                    ),
                    child: Icon(
                      isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                      color: hasActiveSounds
                          ? Colors.white
                          : AppColors.textSecondary,
                      size: 36,
                    ),
                  ),
                ),
                // Timer button
                _ControlButton(
                  icon: Icons.timer_rounded,
                  label: timerMinutes != null ? '$timerMinutes min' : 'Timer',
                  isActive: timerMinutes != null,
                  enabled: true,
                  onTap: onTimerTap,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Control button widget
class _ControlButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  final bool enabled;
  final VoidCallback? onTap;

  const _ControlButton({
    required this.icon,
    required this.label,
    required this.isActive,
    required this.enabled,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: isActive
                  ? AppColors.primary.withValues(alpha: 0.2)
                  : AppColors.surfaceLight,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: enabled
                  ? (isActive ? AppColors.primary : AppColors.textPrimary)
                  : AppColors.textSecondary.withValues(alpha: 0.5),
              size: 24,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              color: enabled
                  ? (isActive ? AppColors.primary : AppColors.textSecondary)
                  : AppColors.textSecondary.withValues(alpha: 0.5),
            ),
          ),
        ],
      ),
    );
  }
}
