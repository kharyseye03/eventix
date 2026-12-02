import 'package:flutter/material.dart';

import '../../../../core/constants/constants.dart';
import '../../data/favorites_mock.dart';

/// Cœur sur fond corail : même état sur la carte et sur la fiche.
class FavoriteButton extends StatelessWidget {
  const FavoriteButton({
    super.key,
    required this.eventId,
    this.size = AppDimens.favoriteButton,
  });

  final String eventId;
  final double size;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: favoriteEventIds,
      builder: (context, ids, _) {
        final isFavorite = ids.contains(eventId);
        return IconButton.filled(
          onPressed: () => toggleFavorite(eventId),
          tooltip: isFavorite
              ? AppStrings.removeFromFavorites
              : AppStrings.addToFavorites,
          icon: Icon(
            isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
            size: AppDimens.iconSize,
          ),
          style: IconButton.styleFrom(
            backgroundColor: AppColors.favorite,
            foregroundColor: AppColors.textPrimary,
            fixedSize: Size.square(size),
            minimumSize: Size.square(size),
            // Sans marge interne ni zone tactile élargie : le cœur reste centré dans son carré
            padding: EdgeInsets.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppDimens.radiusS),
            ),
          ),
        );
      },
    );
  }
}
