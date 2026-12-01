import 'package:flutter/material.dart';

import '../../core/constants/constants.dart';

/// Petit carré orange avec une icône, utilisé dans les boutons et liens d'action.
class AccentIconBox extends StatelessWidget {
  const AccentIconBox({
    super.key,
    this.icon = Icons.arrow_forward_rounded,
    this.size = AppDimens.iconBox,
    this.iconSize = AppDimens.iconSize,
  });

  final IconData icon;
  final double size;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: AppColors.accent,
        borderRadius: BorderRadius.circular(AppDimens.radiusS),
      ),
      child: Icon(icon, size: iconSize, color: AppColors.textPrimary),
    );
  }
}
