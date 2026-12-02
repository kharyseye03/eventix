import 'package:flutter/material.dart';

import '../../core/constants/constants.dart';

/// Petit carré coloré avec une icône, utilisé dans les boutons et liens d'action.
class AccentIconBox extends StatelessWidget {
  const AccentIconBox({
    super.key,
    this.icon = Icons.arrow_forward_rounded,
    this.size = AppDimens.iconBox,
    this.iconSize = AppDimens.iconSize,
    this.color = AppColors.accent,
  });

  final IconData icon;
  final double size;
  final double iconSize;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        // Petits carrés : arrondi réduit, sinon ils deviennent des ronds
        borderRadius: BorderRadius.circular(
          size <= AppDimens.infoIconBox
              ? AppDimens.radiusXs
              : AppDimens.radiusS,
        ),
      ),
      child: Icon(icon, size: iconSize, color: AppColors.textPrimary),
    );
  }
}
