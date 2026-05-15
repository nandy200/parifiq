import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/providers/auth_provider.dart';
import '../../features/auth/screens/login_screen.dart';
import '../../features/auth/screens/onboarding_screen.dart';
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
  final routerNotifier = _RouterNotifier(ref);

  return GoRouter(
    initialLocation: '/login',
    refreshListenable: routerNotifier,
    redirect: (context, state) {
      final auth = ref.read(authProvider);
      final loc = state.matchedLocation;
      final isLoggedIn = auth.isAuthenticated;
      final isAuthRoute = loc == '/login' || loc == '/onboarding';

      if (!isLoggedIn && !isAuthRoute) return '/login';
      if (isLoggedIn && isAuthRoute) {
        return auth.role == 'tutor' ? '/tutor' : '/student';
      }
      return null;
    },
    routes: [
      // Auth routes
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),

      // Student shell (bottom nav)
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            StudentShellScreen(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(routes: [
            GoRoute(
              path: '/student',
              builder: (context, state) => const StudentDashboardScreen(),
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: '/student/browse',
              builder: (context, state) => const DiscoveryScreen(),
              routes: [
                GoRoute(
                  path: 'find-tutor',
                  builder: (context, state) => const FindTutorScreen(),
                ),
              ],
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: '/student/calls',
              builder: (context, state) => const StudentPaymentsScreen(),
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: '/student/settings',
              builder: (context, state) => const SettingsScreen(isTutor: false),
            ),
          ]),
        ],
      ),

      // Tutor shell (bottom nav)
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            TutorShellScreen(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(routes: [
            GoRoute(
              path: '/tutor',
              builder: (context, state) => const TutorStudioScreen(),
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: '/tutor/wallet',
              builder: (context, state) => const EarningsScreen(),
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: '/tutor/settings',
              builder: (context, state) => const SettingsScreen(isTutor: true),
            ),
          ]),
        ],
      ),

      // Full-screen routes (no shell)
      GoRoute(
        path: '/tutor-profile/:id',
        builder: (context, state) => TutorProfileScreen(
          tutorId: state.pathParameters['id'] ?? '',
        ),
      ),
      GoRoute(
        path: '/live-lesson/:id',
        builder: (context, state) => LiveLessonScreen(
          lessonId: state.pathParameters['id'] ?? '',
        ),
      ),
      GoRoute(
        path: '/browse-live/:id',
        builder: (context, state) => BrowseLiveLessonScreen(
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
        path: '/messages/:id',
        builder: (context, state) => MessagesScreen(
          tutorId: state.pathParameters['id'] ?? '',
        ),
      ),
      GoRoute(
        path: '/video-library',
        builder: (context, state) => const VideoLibraryScreen(),
      ),
      GoRoute(
        path: '/go-live',
        builder: (context, state) => const GoLiveScreen(),
      ),
      GoRoute(
        path: '/live-broadcasting',
        builder: (context, state) => const LiveBroadcastingScreen(),
      ),
      GoRoute(
        path: '/subscription-tiers',
        builder: (context, state) => const SubscriptionTiersScreen(),
      ),
    ],
  );
});

// ChangeNotifier that triggers GoRouter re-evaluation on auth change
class _RouterNotifier extends ChangeNotifier {
  _RouterNotifier(Ref ref) {
    ref.listen(authProvider, (_, __) => notifyListeners());
  }
}
