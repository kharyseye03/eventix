import 'package:flutter/material.dart';

import '../../../../core/constants/constants.dart';

/// Pointillés entre les deux parties du billet, avec une encoche de chaque côté.
class PerforatedLine extends StatelessWidget {
  const PerforatedLine({super.key});

  @override
  Widget build(BuildContext context) {
    const notch = SizedBox(
      width: AppDimens.ticketNotch / 2,
      height: AppDimens.ticketNotch,
      child: DecoratedBox(
        decoration: BoxDecoration(color: AppColors.background),
      ),
    );

    return Row(
      children: [
        // Demi-cercles : le fond de l'écran « mord » dans le billet
        const ClipRRect(
          borderRadius: BorderRadius.horizontal(
            right: Radius.circular(AppDimens.ticketNotch / 2),
          ),
          child: notch,
        ),
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final count = (constraints.maxWidth / (AppDimens.dashWidth * 2))
                  .floor();
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(
                  count,
                  (_) => const SizedBox(
                    width: AppDimens.dashWidth,
                    height: AppDimens.borderWidth,
                    child: ColoredBox(color: AppColors.textSecondary),
                  ),
                ),
              );
            },
          ),
        ),
        const ClipRRect(
          borderRadius: BorderRadius.horizontal(
            left: Radius.circular(AppDimens.ticketNotch / 2),
          ),
          child: notch,
        ),
      ],
    );
  }
}
