import 'package:flutter/material.dart';

import '../../core/constants/constants.dart';
import 'app_back_button.dart';

/// Barre du haut : retour à gauche, titre centré, action optionnelle à droite.
class AppTopBar extends StatelessWidget {
  const AppTopBar({super.key, required this.title, this.trailing});

  final String title;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const AppBackButton(),
        Expanded(
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: AppTextStyles.itemTitle,
          ),
        ),
        // Même largeur que le bouton retour : le titre reste centré
        trailing ?? const SizedBox(width: AppDimens.topBarButton),
      ],
    );
  }
}
