import 'package:flutter/material.dart';

import '../../core/constants/constants.dart';
import 'accent_icon_box.dart';

/// Bouton jaune : libellé à gauche, flèche à droite.
/// Pleine largeur par défaut, ou ajusté au contenu avec [compact].
class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.compact = false,
    this.icon = Icons.arrow_forward_rounded,
    this.iconColor = AppColors.accent,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool compact;
  final IconData icon;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    final arrow = Opacity(
      opacity: onPressed == null ? AppDimens.disabledOpacity : 1,
      child: compact
          ? AccentIconBox(
              icon: icon,
              color: iconColor,
              size: AppDimens.iconBoxSmall,
              iconSize: AppDimens.iconSizeSmall,
            )
          : AccentIconBox(icon: icon, color: iconColor),
    );

    if (!compact) {
      return FilledButton(
        onPressed: onPressed,
        child: Row(
          children: [
            Expanded(child: Text(label)),
            arrow,
          ],
        ),
      );
    }

    return FilledButton(
      onPressed: onPressed,
      style: FilledButton.styleFrom(
        minimumSize: const Size(0, AppDimens.chipHeight),
        padding: const EdgeInsets.symmetric(horizontal: AppDimens.spaceM),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimens.radiusS),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label),
          const SizedBox(width: AppDimens.spaceS),
          arrow,
        ],
      ),
    );
  }
}
