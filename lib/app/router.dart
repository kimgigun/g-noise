import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../ui/mixer/mixer_screen.dart';
import '../ui/settings/settings_screen.dart';
import '../ui/settings/licenses_screen.dart';

/// Navigation keys
final rootNavigatorKey = GlobalKey<NavigatorState>();

/// App router configuration - simplified single screen
final appRouter = GoRouter(
  navigatorKey: rootNavigatorKey,
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const MixerScreen(),
    ),
    GoRoute(
      path: '/settings',
      builder: (context, state) => const SettingsScreen(),
    ),
    GoRoute(
      path: '/licenses',
      builder: (context, state) => const LicensesScreen(),
    ),
  ],
);

/// Route names for easier navigation
abstract class AppRoutes {
  static const home = '/';
  static const settings = '/settings';
  static const licenses = '/licenses';
}
