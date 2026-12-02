import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/constants.dart';
import '../../../../core/router/app_router.dart';
import '../../../../shared/widgets/fade_slide_in.dart';
import '../../../../shared/widgets/info_note.dart';
import '../../../../shared/widgets/page_header.dart';
import '../../data/events_mock.dart';
import '../../data/favorites_mock.dart';
import '../../data/models/event.dart';
import '../widgets/category_chips.dart';
import '../widgets/featured_event_card.dart';
import '../widgets/upcoming_event_tile.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  EventCategory? _category;

  void _open(Event event) => context.push(AppRoutes.event(event.id));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        // Se met à jour dès qu'un cœur change, ici ou sur un autre écran
        child: ValueListenableBuilder(
          valueListenable: favoriteEventIds,
          builder: (context, ids, _) {
            // Grandes cartes (événements mis en avant) d'abord, comme sur la maquette, puis par date
            final favorites =
                eventsMock.where((e) => ids.contains(e.id)).toList()..sort(
                  (a, b) => a.featured != b.featured
                      ? (a.featured ? -1 : 1)
                      : a.date.compareTo(b.date),
                );
            // Filtre devenu vide (dernier favori retiré) : on revient à « Tout »
            final category = favorites.any((e) => e.category == _category)
                ? _category
                : null;
            final shown = favorites
                .where((e) => category == null || e.category == category)
                .toList();

            return ListView(
              padding: const EdgeInsets.symmetric(vertical: AppDimens.spaceM),
              children: [
                FadeSlideIn(
                  child: _padded(
                    PageHeader(
                      title: AppStrings.favoritesTitle,
                      subtitle: AppStrings.favoritesSubtitle(favorites.length),
                      icon: Icons.favorite_border_rounded,
                      iconColor: AppColors.favorite,
                    ),
                  ),
                ),
                const SizedBox(height: AppDimens.spaceL),
                if (favorites.isEmpty)
                  _padded(
                    const Text(
                      AppStrings.favoritesEmpty,
                      style: AppTextStyles.body,
                    ),
                  )
                else ...[
                  FadeSlideIn(
                    order: 1,
                    child: CategoryChips(
                      selected: category,
                      events: favorites,
                      onSelected: (c) => setState(() => _category = c),
                    ),
                  ),
                  const SizedBox(height: AppDimens.spaceL),
                  for (final (i, event) in shown.indexed) ...[
                    FadeSlideIn(
                      order: 2 + i,
                      child: _padded(
                        event.featured
                            ? SizedBox(
                                height: AppDimens.featuredCardHeight,
                                child: FeaturedEventCard(
                                  event: event,
                                  onTap: () => _open(event),
                                ),
                              )
                            : UpcomingEventTile(
                                event: event,
                                withFavorite: true,
                                onTap: () => _open(event),
                              ),
                      ),
                    ),
                    const SizedBox(height: AppDimens.spaceM),
                  ],
                ],
                const SizedBox(height: AppDimens.spaceS),
                _padded(
                  const InfoNote(
                    icon: Icons.lightbulb_rounded,
                    title: AppStrings.favoritesNoteTitle,
                    message: AppStrings.favoritesNoteMessage,
                    highlighted: true,
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _padded(Widget child) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: AppDimens.screenPadding),
    child: child,
  );
}
