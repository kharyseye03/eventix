import 'package:flutter/material.dart';

import '../../core/constants/constants.dart';
import 'accent_icon_box.dart';

/// En-tête d'onglet : grand titre, sous-titre, pictogramme coloré à droite.
class PageHeader extends StatelessWidget {
  const PageHeader({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.iconColor,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: AppTextStyles.headline),
              const SizedBox(height: AppDimens.spaceXs),
              Text(subtitle, style: AppTextStyles.caption),
            ],
          ),
        ),
        // Décoratif : rappelle l'icône de l'onglet
        ExcludeSemantics(
          child: AccentIconBox(
            icon: icon,
            color: iconColor,
            size: AppDimens.actionButton,
            iconSize: AppDimens.iconSize,
          ),
        ),
      ],
    );
  }
}
