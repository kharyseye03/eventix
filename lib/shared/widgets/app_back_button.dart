import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/constants.dart';
import '../../core/router/app_router.dart';

/// Bouton retour : carré orange avec une flèche.
class AppBackButton extends StatelessWidget {
  const AppBackButton({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton.filled(
      // Écran ouvert directement (lien) : rien à dépiler, on revient à l'accueil
      onPressed: () =>
          context.canPop() ? context.pop() : context.go(AppRoutes.home),
      tooltip: AppStrings.back,
      icon: const Icon(Icons.chevron_left_rounded),
      style: IconButton.styleFrom(
        backgroundColor: AppColors.accent,
        foregroundColor: AppColors.textPrimary,
        fixedSize: const Size.square(AppDimens.topBarButton),
        minimumSize: const Size.square(AppDimens.topBarButton),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimens.radiusS),
        ),
      ),
    );
  }
}
