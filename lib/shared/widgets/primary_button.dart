import 'package:flutter/material.dart';

import '../../core/constants/constants.dart';
import 'accent_icon_box.dart';

/// Bouton jaune pleine largeur : libellé à gauche, flèche à droite.
class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
  });

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: onPressed,
      child: Row(
        children: [
          Expanded(child: Text(label)),
          Opacity(
            opacity: onPressed == null ? AppDimens.disabledOpacity : 1,
            child: const AccentIconBox(),
          ),
        ],
      ),
    );
  }
}
