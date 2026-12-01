import 'package:flutter/material.dart';

import '../../core/constants/constants.dart';
import 'app_logo.dart';

/// Mise en page commune à l'onboarding et à la connexion :
/// texte et bouton groupés en bas, la photo remplit toute la hauteur restante.
class HeroLayout extends StatelessWidget {
  const HeroLayout({
    super.key,
    required this.image,
    required this.content,
    required this.action,
  });

  /// Photo haute, coupée en bas à l'endroit où le texte commence.
  final String image;
  final Widget content;
  final Widget action;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // Remplit l'écran ; défile seulement si le contenu ne tient pas (petit écran, clavier)
          SliverFillRemaining(
            hasScrollBody: false,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(child: _Hero(image: image)),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppDimens.screenPadding,
                  ),
                  child: content,
                ),
                const SizedBox(height: AppDimens.spaceL),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppDimens.screenPadding,
                  ),
                  child: action,
                ),
                const SafeArea(
                  top: false,
                  child: SizedBox(height: AppDimens.spaceM),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Photo calée en bas : sur un écran plus haut, on voit davantage le haut de la salle
/// au lieu d'un vide entre le texte et le bouton.
class _Hero extends StatelessWidget {
  const _Hero({required this.image});

  final String image;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: Container(
            foregroundDecoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: [0.85, 1],
                colors: [Colors.transparent, AppColors.background],
              ),
            ),
            child: Image.asset(
              image,
              fit: BoxFit.cover,
              alignment: Alignment.bottomCenter,
            ),
          ),
        ),
        // Seul enfant non positionné : fixe la hauteur minimale de la photo,
        // sans quoi elle prendrait sa taille naturelle et pousserait le texte hors écran
        const SizedBox(height: AppDimens.heroMinHeight, width: double.infinity),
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
