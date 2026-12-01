import 'package:flutter/material.dart';

import '../../../../core/constants/constants.dart';
import '../../../../shared/formatters/date_formatter.dart';
import '../../../../shared/formatters/price_formatter.dart';
import '../../../../shared/widgets/primary_button.dart';
import '../../data/models/event.dart';
import 'favorite_button.dart';

/// Grande carte de « À ne pas manquer » : photo plein cadre, infos en bas.
class FeaturedEventCard extends StatelessWidget {
  const FeaturedEventCard({
    super.key,
    required this.event,
    required this.onTap,
  });

  final Event event;

  /// Ouvre la fiche (toucher la carte ou « Réserver »).
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppDimens.radiusL),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(event.image, fit: BoxFit.cover),
          // Assombrit le bas de la photo pour que le texte reste lisible
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: [0.3, 1],
                colors: [Colors.transparent, AppColors.background],
              ),
            ),
          ),
          // Toute la carte est cliquable, sous les boutons
          Material(
            type: MaterialType.transparency,
            child: InkWell(onTap: onTap),
          ),
          Padding(
            padding: const EdgeInsets.all(AppDimens.spaceM),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _DateBadge(date: event.date),
                    const Spacer(),
                    FavoriteButton(eventId: event.id),
                  ],
                ),
                const Spacer(),
                IgnorePointer(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${event.category.singular} · ${event.genre}'
                            .toUpperCase(),
                        style: AppTextStyles.eyebrow,
                      ),
                      const SizedBox(height: AppDimens.spaceXs),
                      Text(event.title, style: AppTextStyles.cardTitle),
                      const SizedBox(height: AppDimens.spaceXs),
                      Text(
                        '${event.venue} · ${event.city}',
                        style: AppTextStyles.caption,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppDimens.spaceM),
                Row(
                  children: [
                    Expanded(
                      child: IgnorePointer(
                        child: Text(
                          formatPriceFrom(event.priceFrom),
                          style: AppTextStyles.price.copyWith(
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),
                    ),
                    PrimaryButton(
                      label: AppStrings.book,
                      onPressed: onTap,
                      compact: true,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DateBadge extends StatelessWidget {
  const _DateBadge({required this.date});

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
