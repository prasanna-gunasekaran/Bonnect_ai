import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/providers/app_providers.dart';
import '../../features/business_profile/business_profile_screen.dart';
import '../../features/finance/earnings_screen.dart';
import '../../features/home/home_screen.dart';
import '../../features/home/stage_detail_screen.dart';
import '../../features/network/network_screen.dart';
import '../../features/onboarding/onboarding_screen.dart';
import '../../features/progress/progress_screen.dart';
import '../../features/settings/help_screen.dart';
import '../../features/settings/settings_screen.dart';
import '../../features/strategies/strategies_screen.dart';
import '../../features/welcome/welcome_screen.dart';
import 'app_shell.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  final rootNavigatorKey = GlobalKey<NavigatorState>();
  final onboardingDone = ref.watch(
    preferencesProvider.select((p) => p.onboardingCompleted),
  );

  return GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: onboardingDone ? '/home' : '/welcome',
    redirect: (context, state) {
      final path = state.uri.path;
      final isIntroRoute = path == '/welcome' || path == '/onboarding';
      if (!onboardingDone && !isIntroRoute) {
        return '/welcome';
      }
      if (onboardingDone && path == '/welcome') {
        return '/home';
      }
      return null;
    },
    routes: [
      GoRoute(
        path: '/welcome',
        builder: (context, state) => const WelcomeScreen(),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            AppShell(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/home',
                builder: (context, state) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/network',
                builder: (context, state) => const NetworkScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/progress',
                builder: (context, state) => const ProgressScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/grow',
                builder: (context, state) => const StrategiesScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/earnings',
                builder: (context, state) => const EarningsScreen(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '/stage/:stageNumber',
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) {
          final num =
              int.tryParse(state.pathParameters['stageNumber'] ?? '1') ?? 1;
          return StageDetailScreen(stageNumber: num.clamp(1, 10));
        },
      ),
      GoRoute(
        path: '/profile',
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) => const BusinessProfileScreen(),
      ),
      GoRoute(
        path: '/settings',
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) => const SettingsScreen(),
      ),
      GoRoute(
        path: '/help',
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) => const HelpScreen(),
      ),
    ],
  );
});
