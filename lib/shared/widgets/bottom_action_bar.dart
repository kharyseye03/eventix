import 'package:flutter/material.dart';

import '../../core/constants/constants.dart';

/// Barre fixée en bas d'écran, séparée du contenu par un filet.
class BottomActionBar extends StatelessWidget {
  const BottomActionBar({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.background,
        border: Border(
          top: BorderSide(
            color: AppColors.divider,
            width: AppDimens.borderWidth,
          ),
        ),
      ),
      child: SafeArea(
        top: false,
        minimum: const EdgeInsets.all(AppDimens.screenPadding),
        child: child,
      ),
    );
  }
}

/// Barre du bas avec un prix à gauche et un bouton à droite.
class PriceActionBar extends StatelessWidget {
  const PriceActionBar({
    super.key,
    required this.caption,
    required this.price,
    required this.actionLabel,
    required this.onAction,
  });

  final String caption;
  final String price;
  final String actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return BottomActionBar(
      child: Row(
        children: [
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(caption, style: AppTextStyles.caption),
              const SizedBox(height: AppDimens.spaceXs),
              Text(price, style: AppTextStyles.title),
            ],
          ),
          const SizedBox(width: AppDimens.spaceL),
          Expanded(
            child: FilledButton(onPressed: onAction, child: Text(actionLabel)),
          ),
        ],
      ),
    );
  }
}
