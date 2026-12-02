import 'package:flutter/material.dart';

import '../../core/constants/constants.dart';
import 'accent_icon_box.dart';

/// Encadré d'information : pictogramme, titre court et une phrase.
class InfoNote extends StatelessWidget {
  const InfoNote({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.highlighted = false,
  });

  final IconData icon;
  final String title;
  final String message;

  /// Fond doré au lieu du gris.
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppDimens.spaceM),
      decoration: BoxDecoration(
        color: highlighted ? AppColors.selectedSurface : AppColors.surface,
        borderRadius: BorderRadius.circular(AppDimens.radiusM),
      ),
      child: Row(
        children: [
          AccentIconBox(icon: icon),
          const SizedBox(width: AppDimens.spaceM),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTextStyles.itemTitle),
                const SizedBox(height: AppDimens.spaceXs),
                Text(message, style: AppTextStyles.caption),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
