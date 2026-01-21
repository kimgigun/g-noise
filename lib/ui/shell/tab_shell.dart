import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/router.dart';
import '../../app/theme.dart';
import '../../state/providers.dart';

/// Shell widget with bottom navigation
class TabShell extends ConsumerWidget {
  final Widget child;

  const TabShell({super.key, required this.child});

  static const _tabs = [
    _TabItem(icon: Icons.home_rounded, label: 'Home', route: AppRoutes.home),
    _TabItem(
        icon: Icons.library_music_rounded,
        label: 'Presets',
        route: AppRoutes.presets),
    _TabItem(
        icon: Icons.queue_music_rounded,
        label: 'Library',
        route: AppRoutes.library),
    _TabItem(
        icon: Icons.settings_rounded,
        label: 'Settings',
        route: AppRoutes.settings),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentIndex = ref.watch(currentTabIndexProvider);

    return Scaffold(
      body: child,
      bottomNavigationBar: NavigationBar(
        selectedIndex: currentIndex,
        onDestinationSelected: (index) {
          ref.read(currentTabIndexProvider.notifier).state = index;
          context.go(_tabs[index].route);
        },
        backgroundColor: AppColors.surface,
        indicatorColor: AppColors.primary.withValues(alpha: 0.2),
        destinations: _tabs
            .map((tab) => NavigationDestination(
                  icon: Icon(tab.icon),
                  label: tab.label,
                ))
            .toList(),
      ),
    );
  }
}

class _TabItem {
  final IconData icon;
  final String label;
  final String route;

  const _TabItem({
    required this.icon,
    required this.label,
    required this.route,
  });
}
