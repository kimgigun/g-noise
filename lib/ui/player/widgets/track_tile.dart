import 'package:flutter/material.dart';

import '../../../app/theme.dart';
import '../../../domain/models/track.dart';

/// A tile widget for displaying a track with volume control
class TrackTile extends StatelessWidget {
  final Track track;
  final VoidCallback onRemove;
  final void Function(double) onVolumeChanged;

  const TrackTile({
    super.key,
    required this.track,
    required this.onRemove,
    required this.onVolumeChanged,
  });

  IconData _getCategoryIcon() {
    return track.category == TrackCategory.noise
        ? Icons.waves_rounded
        : Icons.nature_rounded;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  _getCategoryIcon(),
                  color: AppColors.primary,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      track.name,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    Text(
                      track.category == TrackCategory.noise
                          ? 'Noise'
                          : 'Ambience',
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: onRemove,
                icon: const Icon(
                  Icons.close_rounded,
                  color: AppColors.textSecondary,
                ),
                visualDensity: VisualDensity.compact,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(
                Icons.volume_down_rounded,
                color: AppColors.textSecondary,
                size: 20,
              ),
              Expanded(
                child: Slider(
                  value: track.volume,
                  onChanged: onVolumeChanged,
                ),
              ),
              const Icon(
                Icons.volume_up_rounded,
                color: AppColors.textSecondary,
                size: 20,
              ),
              const SizedBox(width: 8),
              SizedBox(
                width: 40,
                child: Text(
                  '${(track.volume * 100).round()}%',
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                  textAlign: TextAlign.right,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
