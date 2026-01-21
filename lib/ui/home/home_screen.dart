import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/router.dart';
import '../../app/theme.dart';
import '../../data/mock/mock_presets.dart';
import '../../domain/models/preset.dart';
import '../../state/providers.dart';

/// Home screen with quick start options
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('G-Noise'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Quick Start',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 12),
              _QuickStartGrid(
                presets: MockPresets.builtInPresets,
                onPresetTap: (preset) => _startPreset(context, ref, preset),
              ),
              const SizedBox(height: 32),
              const Text(
                'Recent Presets',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 12),
              _RecentPresetsList(
                presets: MockPresets.builtInPresets,
                onPresetTap: (preset) => _startPreset(context, ref, preset),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _startPreset(BuildContext context, WidgetRef ref, Preset preset) {
    ref.read(playerProvider.notifier).startPreset(preset);
    context.push(AppRoutes.player);
  }
}

/// Grid of quick start preset cards
class _QuickStartGrid extends StatelessWidget {
  final List<Preset> presets;
  final void Function(Preset) onPresetTap;

  const _QuickStartGrid({
    required this.presets,
    required this.onPresetTap,
  });

  IconData _getPresetIcon(String name) {
    switch (name.toLowerCase()) {
      case 'focus':
        return Icons.psychology_rounded;
      case 'sleep':
        return Icons.bedtime_rounded;
      case 'calm':
        return Icons.spa_rounded;
      case 'meditate':
        return Icons.self_improvement_rounded;
      default:
        return Icons.music_note_rounded;
    }
  }

  Color _getPresetColor(String name) {
    switch (name.toLowerCase()) {
      case 'focus':
        return const Color(0xFF3B82F6);
      case 'sleep':
        return const Color(0xFF8B5CF6);
      case 'calm':
        return const Color(0xFF22C55E);
      case 'meditate':
        return const Color(0xFFF59E0B);
      default:
        return AppColors.primary;
    }
  }

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 1.3,
      ),
      itemCount: presets.length,
      itemBuilder: (context, index) {
        final preset = presets[index];
        final color = _getPresetColor(preset.name);
        return _QuickStartCard(
          preset: preset,
          icon: _getPresetIcon(preset.name),
          color: color,
          onTap: () => onPresetTap(preset),
        );
      },
    );
  }
}

/// Single quick start card
class _QuickStartCard extends StatelessWidget {
  final Preset preset;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _QuickStartCard({
    required this.preset,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 24),
              ),
              const Spacer(),
              Text(
                preset.name,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '${preset.tracks.length} sounds',
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// List of recent presets
class _RecentPresetsList extends StatelessWidget {
  final List<Preset> presets;
  final void Function(Preset) onPresetTap;

  const _RecentPresetsList({
    required this.presets,
    required this.onPresetTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: presets.length,
      separatorBuilder: (_, __) => const SizedBox(height: 8),
      itemBuilder: (context, index) {
        final preset = presets[index];
        return _RecentPresetTile(
          preset: preset,
          onTap: () => onPresetTap(preset),
        );
      },
    );
  }
}

/// Single recent preset tile
class _RecentPresetTile extends StatelessWidget {
  final Preset preset;
  final VoidCallback onTap;

  const _RecentPresetTile({
    required this.preset,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final trackNames = preset.tracks.map((t) => t.name).join(', ');

    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.playlist_play_rounded,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      preset.name,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      trackNames,
                      style: const TextStyle(
                        fontSize: 13,
                        color: AppColors.textSecondary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.play_arrow_rounded,
                color: AppColors.primary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
