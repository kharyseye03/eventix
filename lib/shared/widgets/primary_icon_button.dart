import 'package:flutter/material.dart';

import '../../core/constants/constants.dart';

/// Bouton carré jaune avec une icône (notifications, filtres…).
class PrimaryIconButton extends StatelessWidget {
  const PrimaryIconButton({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    this.size = AppDimens.actionButton,
  });

  final IconData icon;

  /// Lu par les lecteurs d'écran, l'icône seule ne suffit pas.
  final String tooltip;
  final VoidCallback onPressed;
  final double size;

  @override
  Widget build(BuildContext context) {
    final small = size < AppDimens.actionButton;
    return IconButton.filled(
      onPressed: onPressed,
      tooltip: tooltip,
      icon: Icon(icon, size: small ? AppDimens.iconSize : null),
      style: IconButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.onPrimary,
        fixedSize: Size.square(size),
        minimumSize: Size.square(size),
        padding: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(
            small ? AppDimens.radiusS : AppDimens.radiusM,
          ),
        ),
      ),
    );
  }
}
