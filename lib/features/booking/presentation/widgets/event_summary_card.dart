import 'package:flutter/material.dart';

import '../../../../core/constants/constants.dart';
import '../../../../shared/formatters/date_formatter.dart';
import '../../../events/data/models/event.dart';

/// Rappel de l'événement en haut des écrans de réservation.
class EventSummaryCard extends StatelessWidget {
  const EventSummaryCard({super.key, required this.event});

  final Event event;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppDimens.spaceM),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppDimens.radiusM),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(AppDimens.radiusS),
            child: Image.asset(
              event.image,
              width: AppDimens.summaryThumb,
              height: AppDimens.summaryThumb,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: AppDimens.spaceM),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(event.title, style: AppTextStyles.itemTitle),
                const SizedBox(height: AppDimens.spaceXs),
                Text(
                  '${formatDayMonth(event.date)} · ${formatTime(event.date)}',
                  style: AppTextStyles.caption,
                ),
                Text(
                  '${event.venue} · ${event.city}',
                  style: AppTextStyles.caption,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
