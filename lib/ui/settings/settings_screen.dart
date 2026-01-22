import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/theme.dart';
import '../../state/providers.dart';
import 'licenses_screen.dart';

/// Settings screen
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const _SectionHeader(title: 'Playback'),
            const SizedBox(height: 12),
            _SettingsTile(
              icon: Icons.history_rounded,
              title: 'Auto-load last preset',
              subtitle: 'Resume your last session on app start',
              trailing: Switch(
                value: settings.autoLoadLastPreset,
                onChanged: (value) {
                  ref
                      .read(settingsProvider.notifier)
                      .setAutoLoadLastPreset(value);
                },
              ),
            ),
            const SizedBox(height: 8),
            _SettingsTile(
              icon: Icons.headphones_rounded,
              title: 'Pause on unplug',
              subtitle: 'Pause when headphones are disconnected',
              trailing: Switch(
                value: settings.pauseOnUnplug,
                onChanged: (value) {
                  ref.read(settingsProvider.notifier).setPauseOnUnplug(value);
                },
              ),
            ),
            const SizedBox(height: 8),
            _SettingsTile(
              icon: Icons.timer_off_rounded,
              title: 'Timer ends: Stop playback',
              subtitle: 'Stop playing when timer finishes',
              trailing: Switch(
                value: settings.timerStopsPlayback,
                onChanged: (value) {
                  ref
                      .read(settingsProvider.notifier)
                      .setTimerStopsPlayback(value);
                },
              ),
            ),
            const SizedBox(height: 32),
            const _SectionHeader(title: 'About'),
            const SizedBox(height: 12),
            const _SettingsTile(
              icon: Icons.info_outline_rounded,
              title: 'Version',
              subtitle: '1.0.0 (MVP)',
              trailing: SizedBox.shrink(),
            ),
            const SizedBox(height: 8),
            _SettingsTile(
              icon: Icons.description_outlined,
              title: 'Open Source Licenses',
              subtitle: 'View third-party licenses',
              trailing: const Icon(
                Icons.chevron_right_rounded,
                color: AppColors.textSecondary,
              ),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const LicensesScreen()),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Section header
class _SectionHeader extends StatelessWidget {
  final String title;

  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: AppColors.primary,
        letterSpacing: 0.5,
      ),
    );
  }
}

/// Single settings tile
class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Widget trailing;
  final VoidCallback? onTap;

  const _SettingsTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.trailing,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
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
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  icon,
                  color: AppColors.primary,
                  size: 20,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              trailing,
            ],
          ),
        ),
      ),
    );
  }
}
