import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../ui/shell/tab_shell.dart';
import '../ui/home/home_screen.dart';
import '../ui/player/player_screen.dart';
import '../ui/presets/presets_screen.dart';
import '../ui/library/library_screen.dart';
import '../ui/settings/settings_screen.dart';
import '../ui/settings/licenses_screen.dart';

/// Navigation keys
final rootNavigatorKey = GlobalKey<NavigatorState>();
final shellNavigatorKey = GlobalKey<NavigatorState>();

/// App router configuration
final appRouter = GoRouter(
  navigatorKey: rootNavigatorKey,
  initialLocation: '/',
  routes: [
    ShellRoute(
      navigatorKey: shellNavigatorKey,
      builder: (context, state, child) => TabShell(child: child),
      routes: [
        GoRoute(
          path: '/',
          pageBuilder: (context, state) => const NoTransitionPage(
            child: HomeScreen(),
          ),
        ),
        GoRoute(
          path: '/presets',
          pageBuilder: (context, state) => const NoTransitionPage(
            child: PresetsScreen(),
          ),
        ),
        GoRoute(
          path: '/library',
          pageBuilder: (context, state) => const NoTransitionPage(
            child: LibraryScreen(),
          ),
        ),
        GoRoute(
          path: '/settings',
          pageBuilder: (context, state) => const NoTransitionPage(
            child: SettingsScreen(),
          ),
        ),
      ],
    ),
    GoRoute(
      path: '/player',
      parentNavigatorKey: rootNavigatorKey,
      builder: (context, state) => const PlayerScreen(),
    ),
    GoRoute(
      path: '/licenses',
      parentNavigatorKey: rootNavigatorKey,
      builder: (context, state) => const LicensesScreen(),
    ),
  ],
);

/// Route names for easier navigation
abstract class AppRoutes {
  static const home = '/';
  static const presets = '/presets';
  static const library = '/library';
  static const settings = '/settings';
  static const player = '/player';
  static const licenses = '/licenses';
}
