import 'package:flutter/material.dart';

import '../../../../core/constants/constants.dart';
import '../../../../shared/formatters/date_formatter.dart';

/// Badge crème « 24 / JUIN » posé sur la photo d'un événement.
class DateBadge extends StatelessWidget {
  const DateBadge({super.key, required this.date});

  final DateTime date;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppDimens.dateBadge,
      height: AppDimens.dateBadge,
      decoration: BoxDecoration(
        color: AppColors.badge,
        borderRadius: BorderRadius.circular(AppDimens.radiusS),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('${date.day}', style: AppTextStyles.badgeDay),
          Text(formatMonthShort(date), style: AppTextStyles.badgeMonth),
        ],
      ),
    );
  }
}
