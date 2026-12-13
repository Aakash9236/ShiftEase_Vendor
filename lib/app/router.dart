import 'package:vendor_app/core/core.dart';
import 'package:go_router/go_router.dart';

import '../features/auth/presentation/vendor_auth_screens.dart';
import '../features/shared/presentation/vendor_shell_screen.dart';

GoRouter createVendorRouter(AuthBloc authBloc) {
  final refreshNotifier = BlocListenable(authBloc.stream);

  return GoRouter(
    initialLocation: '/splash',
    refreshListenable: refreshNotifier,
    redirect: (context, state) {
      final auth = authBloc.state;
      final loc = state.matchedLocation;

      const publicRoutes = {'/splash', '/onboarding', '/login', '/otp'};
      final isPublic = publicRoutes.contains(loc);

      if (auth.status == AuthStatus.unknown) {
        return loc == '/splash' ? null : '/splash';
      }
      if (auth.status == AuthStatus.unauthenticated) {
        return isPublic && loc != '/splash' ? null : '/onboarding';
      }
      if (auth.status == AuthStatus.authenticated) {
        if (loc == '/splash' || loc == '/onboarding' || loc == '/login' || loc == '/otp') {
          return '/hub';
        }
      }
      return null;
    },
    routes: [
      GoRoute(path: '/splash', builder: (_, _) => const VendorSplashScreen()),
      GoRoute(
        path: '/onboarding',
        builder: (_, _) => const VendorOnboardingScreen(),
      ),
      GoRoute(path: '/login', builder: (_, _) => const VendorLoginScreen()),
      GoRoute(
        path: '/otp',
        builder: (_, state) {
          final extra = state.extra is Map<String, dynamic>
              ? state.extra as Map<String, dynamic>
              : const <String, dynamic>{};
          return VendorOtpScreen(
            mobileNumber: (extra['mobileNumber'] ?? '').toString(),
            devMockOtp: extra['devMockOtp']?.toString(),
          );
        },
      ),
      GoRoute(path: '/hub', builder: (_, _) => const VendorShellScreen()),
      GoRoute(
        path: '/notifications',
        builder: (_, _) => const VendorNotificationsScreen(),
      ),
    ],
  );
}
