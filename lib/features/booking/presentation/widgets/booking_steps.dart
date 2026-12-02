import 'package:flutter/material.dart';

import '../../../../core/constants/constants.dart';

/// Étapes de la réservation : 1 Billets —— 2 Paiement.
/// Étape passée : coche verte. Étape en cours : pastille jaune.
class BookingSteps extends StatelessWidget {
  const BookingSteps({super.key, required this.current});

  /// 0 = Billets, 1 = Paiement.
  final int current;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _Step(index: 0, current: current, label: AppStrings.stepTickets),
        const Expanded(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: AppDimens.spaceM),
            child: Divider(color: AppColors.divider),
          ),
        ),
        _Step(index: 1, current: current, label: AppStrings.stepPayment),
      ],
    );
  }
}

class _Step extends StatelessWidget {
  const _Step({
    required this.index,
    required this.current,
    required this.label,
  });

  final int index;
  final int current;
  final String label;

  @override
  Widget build(BuildContext context) {
    final done = index < current;
    final active = index == current;

    final Widget dot;
    if (done) {
      dot = Container(
        width: AppDimens.stepDot,
        height: AppDimens.stepDot,
        decoration: BoxDecoration(
          color: AppColors.success,
          borderRadius: BorderRadius.circular(AppDimens.radiusS / 2),
        ),
        child: const Icon(
          Icons.check_rounded,
          size: AppDimens.iconSizeSmall,
          color: AppColors.textPrimary,
        ),
      );
    } else {
      dot = Container(
        width: AppDimens.stepDot,
        height: AppDimens.stepDot,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: active ? AppColors.primary : Colors.transparent,
          border: Border.all(
            color: active ? AppColors.primary : AppColors.textSecondary,
            width: AppDimens.borderWidth,
          ),
        ),
        child: Text(
          '${index + 1}',
          style: AppTextStyles.badgeMonth.copyWith(
            color: active ? AppColors.onPrimary : AppColors.textSecondary,
          ),
        ),
      );
    }

    return Row(
      children: [
        dot,
        const SizedBox(width: AppDimens.spaceS),
        Text(
          label,
          style: AppTextStyles.caption.copyWith(
            color: active
                ? AppColors.primary
                : done
                ? AppColors.textPrimary
                : AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}
