import 'package:flutter/material.dart';

import '../../../../core/constants/constants.dart';
import '../../../../shared/formatters/date_formatter.dart';
import '../../../../shared/formatters/price_formatter.dart';
import '../../../../shared/widgets/accent_icon_box.dart';
import '../../data/models/event.dart';
import 'favorite_button.dart';

/// Ligne compacte d'événement (« Ça se passe bientôt », favoris).
class UpcomingEventTile extends StatelessWidget {
  const UpcomingEventTile({
    super.key,
    required this.event,
    required this.onTap,
    this.withFavorite = false,
  });

  final Event event;
  final VoidCallback onTap;

  /// Version encadrée avec le cœur en haut à droite (onglet Favoris).
  final bool withFavorite;

  @override
  Widget build(BuildContext context) {
    const arrow = AccentIconBox(
      icon: Icons.chevron_right_rounded,
      size: AppDimens.iconBoxSmall,
      iconSize: AppDimens.iconSizeSmall,
    );

    return Material(
      color: withFavorite ? AppColors.surface : Colors.transparent,
      borderRadius: BorderRadius.circular(AppDimens.radiusM),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppDimens.radiusM),
        child: Padding(
          padding: EdgeInsets.all(withFavorite ? AppDimens.spaceS : 0),
          child: _content(
            withFavorite
                ? SizedBox(
                    height: _thumbHeight,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        FavoriteButton(
                          eventId: event.id,
                          size: AppDimens.iconBox,
                        ),
                        arrow,
                      ],
                    ),
                  )
                : arrow,
          ),
        ),
      ),
    );
  }

  double get _thumbHeight =>
      withFavorite ? AppDimens.favoriteThumbHeight : AppDimens.thumbHeight;

  Widget _content(Widget trailing) {
    return Row(
      children: [
        // Même liseré clair que les grandes cartes, autour de la photo seulement
        Container(
          foregroundDecoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppDimens.radiusM),
            border: Border.all(
              color: AppColors.cardBorder,
              width: AppDimens.borderWidth,
            ),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppDimens.radiusM),
            child: Image.asset(
              event.image,
              width: AppDimens.thumbWidth,
              height: _thumbHeight,
              fit: BoxFit.cover,
            ),
          ),
        ),
        const SizedBox(width: AppDimens.spaceM),
        Expanded(
          // Favoris : même hauteur que la photo, pour caler le prix en bas,
          // à la hauteur de la flèche (et le titre en haut, à la hauteur du cœur)
          child: SizedBox(
            height: withFavorite ? _thumbHeight : null,
            child: _texts(),
          ),
        ),
        const SizedBox(width: AppDimens.spaceS),
        trailing,
      ],
    );
  }

  Widget _texts() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          event.title,
          style: AppTextStyles.itemTitle,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: AppDimens.spaceXs),
        // Favoris : date et lieu sur deux lignes, comme sur la maquette
        if (withFavorite) ...[
          Text(formatDayMonth(event.date), style: AppTextStyles.label),
          Text(
            event.venue,
            style: AppTextStyles.caption,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ] else
          Text(
            '${formatDayMonth(event.date)} · ${event.venue}',
            style: AppTextStyles.caption,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        if (withFavorite)
          const Spacer()
        else
          const SizedBox(height: AppDimens.spaceS),
        Text(formatPriceFrom(event.priceFrom), style: AppTextStyles.price),
      ],
    );
  }
}
