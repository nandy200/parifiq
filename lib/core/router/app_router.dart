import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/providers/auth_provider.dart';
import '../../features/auth/screens/login_screen.dart';
import '../../features/auth/screens/onboarding_screen.dart';
import '../../features/auth/screens/create_account_screen.dart';
import '../../features/student/screens/student_dashboard_screen.dart';
import '../../features/student/screens/discovery_screen.dart';
import '../../features/student/screens/find_tutor_screen.dart';
import '../../features/student/screens/tutor_profile_screen.dart';
import '../../features/student/screens/live_lesson_screen.dart';
import '../../features/student/screens/browse_live_lesson_screen.dart';
import '../../features/student/screens/video_call_screen.dart';
import '../../features/student/screens/video_library_screen.dart';
import '../../features/student/screens/messages_screen.dart';
import '../../features/student/screens/student_payments_screen.dart';
import '../../features/tutor/screens/tutor_studio_screen.dart';
import '../../features/tutor/screens/go_live_screen.dart';
import '../../features/tutor/screens/live_broadcasting_screen.dart';
import '../../features/tutor/screens/earnings_screen.dart';
import '../../features/tutor/screens/subscription_tiers_screen.dart';
import '../../features/shared/screens/settings_screen.dart';
import '../../features/shared/screens/student_shell_screen.dart';
import '../../features/shared/screens/tutor_shell_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final notifier = _RouterNotifier(ref);

  return GoRouter(
    initialLocation: '/login',
    refreshListenable: notifier,
    redirect: (context, state) {
      final auth = ref.read(authProvider);
      final loc  = state.matchedLocation;
      final isLoggedIn  = auth.isAuthenticated;
      final isAuthRoute = loc == '/login' || loc == '/onboarding' || loc == '/create-account';

      if (!isLoggedIn && !isAuthRoute) return '/login';
      if (isLoggedIn && isAuthRoute) {
        return auth.role == 'tutor' ? '/tutor-studio' : '/home';
      }
      return null;
    },
    routes: [
      // ── Auth ────────────────────────────────────────────────────────────
      GoRoute(
        path: '/login',
        builder: (_, __) => const LoginScreen(),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (_, __) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/create-account',
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>?;
          final role = extra?['role'] as String? ?? 'student';
          final interests = List<String>.from(extra?['interests'] ?? []);
          return CreateAccountScreen(
            initialRole: role,
            initialInterests: interests,
          );
        },
      ),

      // ── Student shell (/home /browse /messages /library /student-dashboard)
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) =>
            StudentShellScreen(navigationShell: shell),
        branches: [
          // 0 — Home (discovery feed)
          StatefulShellBranch(routes: [
            GoRoute(
              path: '/home',
              builder: (_, __) => const DiscoveryScreen(),
            ),
          ]),

          // 1 — Browse live lessons
          StatefulShellBranch(routes: [
            GoRoute(
              path: '/browse',
              builder: (_, __) => const FindTutorScreen(),
            ),
          ]),

          // 2 — Messages (list → thread)
          StatefulShellBranch(routes: [
            GoRoute(
              path: '/messages',
              builder: (_, __) => const _MessagesListPlaceholder(),
              routes: [
                GoRoute(
                  path: ':userId',
                  builder: (context, state) => MessagesScreen(
                    tutorId: state.pathParameters['userId'] ?? '',
                  ),
                ),
              ],
            ),
          ]),

          // 3 — Video library
          StatefulShellBranch(routes: [
            GoRoute(
              path: '/library',
              builder: (_, __) => const VideoLibraryScreen(),
            ),
          ]),

          // 4 — Student dashboard
          StatefulShellBranch(routes: [
            GoRoute(
              path: '/student-dashboard',
              builder: (_, __) => const StudentDashboardScreen(),
            ),
          ]),
        ],
      ),

      // ── Tutor shell (/tutor-studio /tutor-analytics /wallet) ───────────
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) =>
            TutorShellScreen(navigationShell: shell),
        branches: [
          // 0 — Studio
          StatefulShellBranch(routes: [
            GoRoute(
              path: '/tutor-studio',
              builder: (_, __) => const TutorStudioScreen(),
            ),
          ]),

          // 1 — Analytics
          StatefulShellBranch(routes: [
            GoRoute(
              path: '/tutor-analytics',
              builder: (_, __) => const _TutorAnalyticsPlaceholder(),
            ),
          ]),

          // 2 — Wallet / earnings
          StatefulShellBranch(routes: [
            GoRoute(
              path: '/wallet',
              builder: (_, __) => const EarningsScreen(),
            ),
          ]),
        ],
      ),

      // ── Full-screen routes ──────────────────────────────────────────────
      GoRoute(
        path: '/find-tutor',
        builder: (_, __) => const FindTutorScreen(),
      ),
      GoRoute(
        path: '/tutor-profile/:id',
        builder: (context, state) => TutorProfileScreen(
          tutorId: state.pathParameters['id'] ?? '',
        ),
      ),
      GoRoute(
        path: '/live-stream/:id',
        builder: (context, state) => LiveLessonScreen(
          lessonId: state.pathParameters['id'] ?? '',
        ),
      ),
      GoRoute(
        path: '/video-call/:id',
        builder: (context, state) => VideoCallScreen(
          callId: state.pathParameters['id'] ?? '',
        ),
      ),
      GoRoute(
        path: '/settings',
        builder: (context, state) {
          final isTutor = state.uri.queryParameters['tutor'] == 'true';
          return SettingsScreen(isTutor: isTutor);
        },
      ),
      GoRoute(
        path: '/community',
        builder: (_, __) => const _CommunityPlaceholder(),
      ),

      // ── Tutor full-screen ───────────────────────────────────────────────
      GoRoute(
        path: '/go-live',
        builder: (_, __) => const GoLiveScreen(),
      ),
      GoRoute(
        path: '/live-broadcasting',
        builder: (_, __) => const LiveBroadcastingScreen(),
      ),
      GoRoute(
        path: '/subscription-tiers',
        builder: (_, __) => const SubscriptionTiersScreen(),
      ),

      // ── Legacy aliases (keep existing screen push() calls working) ──────
      GoRoute(
        path: '/student',
        redirect: (_, __) => '/home',
      ),
      GoRoute(
        path: '/student/browse',
        redirect: (_, __) => '/browse',
      ),
      GoRoute(
        path: '/student/browse/find-tutor',
        redirect: (_, __) => '/find-tutor',
      ),
      GoRoute(
        path: '/student/calls',
        builder: (_, __) => const StudentPaymentsScreen(),
      ),
      GoRoute(
        path: '/student/settings',
        redirect: (_, __) => '/settings',
      ),
      GoRoute(
        path: '/tutor',
        redirect: (_, __) => '/tutor-studio',
      ),
      GoRoute(
        path: '/tutor/wallet',
        redirect: (_, __) => '/wallet',
      ),
      GoRoute(
        path: '/tutor/settings',
        redirect: (_, __) => '/settings?tutor=true',
      ),
      GoRoute(
        path: '/live-lesson/:id',
        redirect: (context, state) =>
            '/live-stream/${state.pathParameters['id']}',
      ),
      GoRoute(
        path: '/browse-live/:id',
        builder: (context, state) => BrowseLiveLessonScreen(
          lessonId: state.pathParameters['id'] ?? '',
        ),
      ),
      GoRoute(
        path: '/messages/:id',
        redirect: (context, state) =>
            '/messages/${state.pathParameters['id']}',
      ),
      GoRoute(
        path: '/video-library',
        redirect: (_, __) => '/library',
      ),
    ],
  );
});

// ── Placeholder screens ─────────────────────────────────────────────────────

class _MessagesListPlaceholder extends StatelessWidget {
  const _MessagesListPlaceholder();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.chat_bubble_outline,
                  size: 48, color: Theme.of(context).colorScheme.outline),
              const SizedBox(height: 16),
              Text(
                'Messages',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              Text(
                'Your conversations will appear here.',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TutorAnalyticsPlaceholder extends StatelessWidget {
  const _TutorAnalyticsPlaceholder();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.bar_chart_outlined,
                  size: 48, color: Theme.of(context).colorScheme.outline),
              const SizedBox(height: 16),
              Text(
                'Analytics',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              Text(
                'Detailed performance insights coming soon.',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CommunityPlaceholder extends StatelessWidget {
  const _CommunityPlaceholder();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(title: const Text('Community')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.people_outline,
                size: 48, color: Theme.of(context).colorScheme.outline),
            const SizedBox(height: 16),
            Text(
              'Community',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              'Connect with tutors and students.',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}

// ── Auth-reactive router notifier ───────────────────────────────────────────

class _RouterNotifier extends ChangeNotifier {
  _RouterNotifier(Ref ref) {
    ref.listen(authProvider, (_, __) => notifyListeners());
  }
}
