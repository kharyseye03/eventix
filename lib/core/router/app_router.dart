import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/screens/otp_screen.dart';
import '../../features/auth/presentation/screens/phone_login_screen.dart';
import '../../features/onboarding/presentation/screens/onboarding_screen.dart';
import '../constants/constants.dart';

/// Chemins de toutes les routes de l'app.
abstract final class AppRoutes {
  static const String onboarding = '/onboarding';
  static const String phoneLogin = '/login';
  static const String otp = '/login/otp';
}

final GoRouter appRouter = GoRouter(
  initialLocation: AppRoutes.onboarding,
  routes: [
    GoRoute(
      path: AppRoutes.onboarding,
      pageBuilder: (context, state) =>
          _fadePage(context, state, const OnboardingScreen()),
    ),
    GoRoute(
      path: AppRoutes.phoneLogin,
      pageBuilder: (context, state) =>
          _fadePage(context, state, const PhoneLoginScreen()),
    ),
    GoRoute(
      path: AppRoutes.otp,
      pageBuilder: (context, state) => _fadePage(
        context,
        state,
        // extra est perdu si la page web est rechargée : on affiche alors sans numéro
        OtpScreen(phone: state.extra as String? ?? ''),
      ),
    ),
  ],
);

/// Fondu enchaîné : les écrans partagent la même photo, un glissement casserait l'effet.
CustomTransitionPage<void> _fadePage(
  BuildContext context,
  GoRouterState state,
  Widget child,
) {
  final duration = AppDurations.resolve(context, AppDurations.slow);
  return CustomTransitionPage<void>(
    key: state.pageKey,
    child: child,
    transitionDuration: duration,
    reverseTransitionDuration: duration,
    transitionsBuilder: (context, animation, secondaryAnimation, child) =>
        FadeTransition(
          opacity: CurvedAnimation(parent: animation, curve: Curves.easeOut),
          child: child,
        ),
  );
}
