import 'package:flutter/material.dart';

import '../../../../core/constants/constants.dart';
import '../../../../shared/formatters/date_formatter.dart';
import '../../../../shared/formatters/price_formatter.dart';
import '../../../../shared/widgets/accent_icon_box.dart';
import '../../data/models/event.dart';

/// Ligne compacte de « Ça se passe bientôt ».
class UpcomingEventTile extends StatelessWidget {
  const UpcomingEventTile({super.key, required this.event, required this.onTap});

  final Event event;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppDimens.radiusM),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(AppDimens.radiusM),
            child: Image.asset(
              event.image,
              width: AppDimens.thumbWidth,
              height: AppDimens.thumbHeight,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: AppDimens.spaceM),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  event.title,
                  style: AppTextStyles.itemTitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: AppDimens.spaceXs),
                Text(
                  '${formatDayMonth(event.date)} · ${event.venue}',
                  style: AppTextStyles.caption,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: AppDimens.spaceS),
                Text(
                  formatPriceFrom(event.priceFrom),
                  style: AppTextStyles.price,
                ),
              ],
            ),
          ),
          const SizedBox(width: AppDimens.spaceS),
          const AccentIconBox(
            icon: Icons.chevron_right_rounded,
            size: AppDimens.iconBoxSmall,
            iconSize: AppDimens.iconSizeSmall,
          ),
        ],
      ),
    );
  }
}
