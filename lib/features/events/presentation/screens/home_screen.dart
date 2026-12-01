import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/constants.dart';
import '../../../../core/router/app_router.dart';
import '../../../../shared/widgets/fade_slide_in.dart';
import '../../../../shared/widgets/primary_icon_button.dart';
import '../../../../shared/widgets/section_header.dart';
import '../../data/events_mock.dart';
import '../../data/models/event.dart';
import '../widgets/category_chips.dart';
import '../widgets/featured_event_card.dart';
import '../widgets/upcoming_event_tile.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  /// null = « Tout ».
  EventCategory? _category;

  // shortcut: les boutons sans écran de destination ne font rien,
  // à brancher au fur et à mesure (recherche, filtres, notifications, « Tout voir »)
  void _notYetAvailable() {}

  void _openEvent(Event event) => context.push(AppRoutes.event(event.id));

  @override
  Widget build(BuildContext context) {
    final events = eventsMock
        .where((e) => _category == null || e.category == _category)
        .toList()
      ..sort((a, b) => a.date.compareTo(b.date));
    final featured = events.where((e) => e.featured).toList();
    final upcoming = events.where((e) => !e.featured).toList();

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.symmetric(vertical: AppDimens.spaceM),
          children: [
            FadeSlideIn(child: _padded(_header())),
            const SizedBox(height: AppDimens.spaceL),
            FadeSlideIn(order: 1, child: _padded(_searchRow())),
            const SizedBox(height: AppDimens.spaceM),
            FadeSlideIn(
              order: 2,
              child: CategoryChips(
                selected: _category,
                onSelected: (category) => setState(() => _category = category),
              ),
            ),
            if (featured.isNotEmpty) ...[
              const SizedBox(height: AppDimens.spaceL),
              FadeSlideIn(
                order: 3,
                child: Column(
                  children: [
                    _padded(
                      SectionHeader(
                        title: AppStrings.featuredTitle,
                        actionLabel: AppStrings.seeAll,
                        onAction: _notYetAvailable,
                      ),
                    ),
                    const SizedBox(height: AppDimens.spaceS),
                    _featuredCarousel(featured),
                  ],
                ),
              ),
            ],
            if (upcoming.isNotEmpty) ...[
              const SizedBox(height: AppDimens.spaceL),
              FadeSlideIn(
                order: 4,
                child: _padded(
                  Column(
                    children: [
                      SectionHeader(
                        title: AppStrings.upcomingTitle,
                        actionLabel: AppStrings.seeAll,
                        onAction: _notYetAvailable,
                      ),
                      const SizedBox(height: AppDimens.spaceS),
                      for (final event in upcoming) ...[
                        UpcomingEventTile(
                          event: event,
                          onTap: () => _openEvent(event),
                        ),
                        const SizedBox(height: AppDimens.spaceM),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _padded(Widget child) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: AppDimens.screenPadding),
    child: child,
  );

  Widget _header() {
    return Row(
      children: [
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(AppStrings.homeEyebrow, style: AppTextStyles.eyebrow),
              SizedBox(height: AppDimens.spaceXs),
              Row(
                children: [
                  Icon(
                    Icons.location_on_rounded,
                    color: AppColors.primary,
                    size: AppDimens.iconSize,
                  ),
                  SizedBox(width: AppDimens.spaceXs),
                  Flexible(
                    child: Text(
                      AppStrings.homeLocation,
                      style: AppTextStyles.title,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        PrimaryIconButton(
          icon: Icons.notifications_none_rounded,
          tooltip: AppStrings.notifications,
          onPressed: _notYetAvailable,
        ),
      ],
    );
  }

  Widget _searchRow() {
    return Row(
      children: [
        const Expanded(
          child: TextField(
            // shortcut: la recherche ne filtre rien pour l'instant, à brancher avec l'API
            style: AppTextStyles.input,
            textInputAction: TextInputAction.search,
            decoration: InputDecoration(
              hintText: AppStrings.searchHint,
              prefixIcon: Icon(
                Icons.search_rounded,
                color: AppColors.textSecondary,
              ),
            ),
          ),
        ),
        const SizedBox(width: AppDimens.spaceM),
        PrimaryIconButton(
          icon: Icons.tune_rounded,
          tooltip: AppStrings.filters,
          onPressed: _notYetAvailable,
        ),
      ],
    );
  }

  Widget _featuredCarousel(List<Event> featured) {
    final width =
        MediaQuery.sizeOf(context).width * AppDimens.featuredCardWidthFactor;
    // Une seule carte : elle prend toute la largeur, sans aperçu de la suivante
    final cardWidth = featured.length == 1
        ? MediaQuery.sizeOf(context).width - 2 * AppDimens.screenPadding
        : width;

    return SizedBox(
      height: AppDimens.featuredCardHeight,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: AppDimens.screenPadding),
        itemCount: featured.length,
        separatorBuilder: (_, _) => const SizedBox(width: AppDimens.spaceM),
        itemBuilder: (context, index) => SizedBox(
          width: cardWidth,
          child: FeaturedEventCard(
            event: featured[index],
            onTap: () => _openEvent(featured[index]),
          ),
        ),
      ),
    );
  }
}
