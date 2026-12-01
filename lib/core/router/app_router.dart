import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/screens/otp_screen.dart';
import '../../features/auth/presentation/screens/phone_login_screen.dart';
import '../../features/events/presentation/screens/event_detail_screen.dart';
import '../../features/events/presentation/screens/home_screen.dart';
import '../../features/onboarding/presentation/screens/onboarding_screen.dart';
import '../../shared/widgets/app_bottom_nav.dart';
import '../../shared/widgets/coming_soon_screen.dart';
import '../constants/constants.dart';

/// Chemins de toutes les routes de l'app.
abstract final class AppRoutes {
  static const String onboarding = '/onboarding';
  static const String phoneLogin = '/login';
  static const String otp = '/login/otp';

  // Onglets de la barre du bas
  static const String home = '/home';
  static const String favorites = '/favorites';
  static const String tickets = '/tickets';
  static const String profile = '/profile';

  // Au-dessus des onglets (sans barre du bas)
  static const String eventDetail = '/event/:id';
  static String event(String id) => '/event/$id';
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
    // Chaque onglet garde son état (défilement, filtres) quand on change d'onglet
    StatefulShellRoute.indexedStack(
      pageBuilder: (context, state, shell) => _fadePage(
        context,
        state,
        Scaffold(
          body: shell,
          bottomNavigationBar: AppBottomNav(
            currentIndex: shell.currentIndex,
            // Retoucher l'onglet actif le ramène à sa page de départ
            onTap: (index) => shell.goBranch(
              index,
              initialLocation: index == shell.currentIndex,
            ),
          ),
        ),
      ),
      branches: [
        _tab(AppRoutes.home, const HomeScreen()),
        _tab(
          AppRoutes.favorites,
          const ComingSoonScreen(title: AppStrings.tabFavorites),
        ),
        _tab(
          AppRoutes.tickets,
          const ComingSoonScreen(title: AppStrings.tabTickets),
        ),
        _tab(
          AppRoutes.profile,
          const ComingSoonScreen(title: AppStrings.tabProfile),
        ),
      ],
    ),
    GoRoute(
      path: AppRoutes.eventDetail,
      pageBuilder: (context, state) => _fadePage(
        context,
        state,
        EventDetailScreen(eventId: state.pathParameters['id']!),
      ),
    ),
  ],
);

StatefulShellBranch _tab(String path, Widget screen) => StatefulShellBranch(
  routes: [GoRoute(path: path, builder: (context, state) => screen)],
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
