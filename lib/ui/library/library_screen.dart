import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/theme.dart';
import '../../data/mock/mock_library.dart';
import '../../domain/models/preset.dart';
import '../../domain/models/track.dart';
import '../../state/providers.dart';

/// Library screen showing all available sounds
class LibraryScreen extends ConsumerWidget {
  const LibraryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final playerState = ref.watch(playerProvider);
    final addedTrackIds = playerState.trackIds;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Library'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _SectionHeader(
                title: 'Noise',
                icon: Icons.waves_rounded,
              ),
              const SizedBox(height: 12),
              _TrackGrid(
                tracks: MockLibrary.noiseTracks,
                addedTrackIds: addedTrackIds,
                onAddTrack: (track) => _addTrack(context, ref, track),
              ),
              const SizedBox(height: 32),
              const _SectionHeader(
                title: 'Ambience',
                icon: Icons.nature_rounded,
              ),
              const SizedBox(height: 12),
              _TrackGrid(
                tracks: MockLibrary.ambienceTracks,
                addedTrackIds: addedTrackIds,
                onAddTrack: (track) => _addTrack(context, ref, track),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _addTrack(BuildContext context, WidgetRef ref, Track track) {
    final success = ref.read(playerProvider.notifier).addTrack(track);
    if (!success) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text(
            'Maximum $maxTracksPerPreset tracks allowed',
          ),
          action: SnackBarAction(
            label: 'OK',
            onPressed: () {},
          ),
        ),
      );
    }
  }
}

/// Section header with icon
class _SectionHeader extends StatelessWidget {
  final String title;
  final IconData icon;

  const _SectionHeader({
    required this.title,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          icon,
          color: AppColors.primary,
          size: 24,
        ),
        const SizedBox(width: 8),
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }
}

/// Grid of track tiles
class _TrackGrid extends StatelessWidget {
  final List<Track> tracks;
  final Set<String> addedTrackIds;
  final void Function(Track) onAddTrack;

  const _TrackGrid({
    required this.tracks,
    required this.addedTrackIds,
    required this.onAddTrack,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.9,
      ),
      itemCount: tracks.length,
      itemBuilder: (context, index) {
        final track = tracks[index];
        final isAdded = addedTrackIds.contains(track.id);
        return _TrackTile(
          track: track,
          isAdded: isAdded,
          onAdd: () => onAddTrack(track),
        );
      },
    );
  }
}

/// Single track tile in the library
class _TrackTile extends StatelessWidget {
  final Track track;
  final bool isAdded;
  final VoidCallback onAdd;

  const _TrackTile({
    required this.track,
    required this.isAdded,
    required this.onAdd,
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
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: isAdded ? null : onAdd,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: isAdded
                      ? AppColors.success.withValues(alpha: 0.2)
                      : AppColors.primary.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  _getTrackIcon(),
                  color: isAdded ? AppColors.success : AppColors.primary,
                  size: 24,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                track.name,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textPrimary,
                ),
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),
              Text(
                isAdded ? 'Added' : 'Add',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  color: isAdded ? AppColors.success : AppColors.primary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
