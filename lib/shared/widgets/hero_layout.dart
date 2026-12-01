import 'package:flutter/material.dart';

import '../../core/constants/constants.dart';
import 'app_logo.dart';

/// Mise en page commune à l'onboarding et à la connexion :
/// photo fondue en haut avec le logo, contenu dessous, bouton en bas.
class HeroLayout extends StatelessWidget {
  const HeroLayout({
    super.key,
    required this.image,
    required this.heroFraction,
    required this.content,
    required this.action,
  });

  final String image;

  /// Part de la hauteur de la photo à afficher (0 à 1).
  final double heroFraction;
  final Widget content;
  final Widget action;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) => SingleChildScrollView(
          // Défile seulement si l'écran est trop petit, le texte agrandi ou le clavier ouvert
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: IntrinsicHeight(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _hero(),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppDimens.screenPadding,
                    ),
                    child: content,
                  ),
                  // L'espace restant est partagé 2/3 au-dessus du bouton, 1/3 en dessous :
                  // le bouton reste bas sans laisser un grand vide sous le texte
                  const Spacer(flex: 2),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      AppDimens.screenPadding,
                      AppDimens.spaceL,
                      AppDimens.screenPadding,
                      0,
                    ),
                    child: action,
                  ),
                  const Spacer(),
                  const SafeArea(
                    top: false,
                    child: SizedBox(height: AppDimens.spaceM),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _hero() {
    return Stack(
      children: [
        AspectRatio(
          aspectRatio: AppDimens.heroImageAspect / heroFraction,
          child: Container(
            foregroundDecoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: [0.7, 1],
                colors: [Colors.transparent, AppColors.background],
              ),
            ),
            child: Image.asset(
              image,
              fit: BoxFit.cover,
              alignment: Alignment.topCenter,
            ),
          ),
        ),
        const SafeArea(
          minimum: EdgeInsets.fromLTRB(
            AppDimens.screenPadding,
            AppDimens.spaceM,
            AppDimens.screenPadding,
            0,
          ),
          child: AppLogo(),
        ),
      ],
    );
  }
}
