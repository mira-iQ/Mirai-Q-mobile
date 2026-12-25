import 'package:go_router/go_router.dart';

import '../core/device/capability_probe.dart';
import '../core/storage/profile_store.dart';
import '../features/dashboard/dashboard_screen.dart';
import '../features/onboarding/onboarding_screen.dart';

/// Route contract from the product docs: `/onboarding` then `/dashboard`.
/// The remaining six routes are added screen by screen.
GoRouter buildRouter(ProfileStore store) {
  return GoRouter(
    initialLocation: store.onboardingComplete ? '/dashboard' : '/onboarding',
    routes: [
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => OnboardingScreen(
          store: store,
          probe: PlatformCapabilityProbe(),
          onFinished: () => context.go('/dashboard'),
        ),
      ),
      GoRoute(
        path: '/dashboard',
        redirect: (context, state) =>
            store.onboardingComplete ? null : '/onboarding',
        builder: (context, state) => DashboardScreen(
          store: store,
          onRestartSetup: () => context.go('/onboarding'),
        ),
      ),
    ],
  );
}
