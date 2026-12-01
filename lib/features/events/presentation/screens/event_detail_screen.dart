import 'package:flutter/material.dart';

import '../../../../core/constants/constants.dart';
import '../../../../shared/formatters/date_formatter.dart';
import '../../../../shared/formatters/price_formatter.dart';
import '../../../../shared/widgets/accent_icon_box.dart';
import '../../../../shared/widgets/app_back_button.dart';
import '../../../../shared/widgets/fade_slide_in.dart';
import '../../data/events_mock.dart';
import '../../data/models/event.dart';
import '../widgets/favorite_button.dart';

class EventDetailScreen extends StatelessWidget {
  const EventDetailScreen({super.key, required this.eventId});

  final String eventId;

  @override
  Widget build(BuildContext context) {
    final event = findEventById(eventId);
    // Lien vers un id inconnu (ancien lien, événement supprimé…)
    if (event == null) {
      return const Scaffold(
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.all(AppDimens.spaceM),
                child: AppBackButton(),
              ),
              Expanded(
                child: Center(
                  child: Text(AppStrings.eventNotFound, style: AppTextStyles.body),
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      bottomNavigationBar: _BottomBar(event: event),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _Header(event: event),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppDimens.screenPadding,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  FadeSlideIn(
                    child: Text(
                      '${event.category.singular} · ${event.genre}'.toUpperCase(),
                      style: AppTextStyles.eyebrow,
                    ),
                  ),
                  const SizedBox(height: AppDimens.spaceS),
                  FadeSlideIn(
                    order: 1,
                    child: Text(event.title, style: AppTextStyles.headline),
                  ),
                  const SizedBox(height: AppDimens.spaceM),
                  FadeSlideIn(order: 2, child: _InfoCard(event: event)),
                  const SizedBox(height: AppDimens.spaceL),
                  FadeSlideIn(
                    order: 3,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(event.tagline, style: AppTextStyles.title),
                        const SizedBox(height: AppDimens.spaceS),
                        Text(event.description, style: AppTextStyles.body),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppDimens.spaceL),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Photo fondue vers le noir, avec retour, titre et favori par-dessus.
class _Header extends StatelessWidget {
  const _Header({required this.event});

  final Event event;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        AspectRatio(
          aspectRatio: AppDimens.eventImageAspect,
          child: Container(
            foregroundDecoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: [0.55, 1],
                colors: [Colors.transparent, AppColors.background],
              ),
            ),
            child: Image.asset(event.image, fit: BoxFit.cover),
          ),
        ),
        SafeArea(
          minimum: const EdgeInsets.all(AppDimens.spaceM),
          child: Row(
            children: [
              const AppBackButton(),
              const Expanded(
                child: Text(
                  AppStrings.eventScreenTitle,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.label,
                ),
              ),
              FavoriteButton(eventId: event.id, size: AppDimens.topBarButton),
            ],
          ),
        ),
      ],
    );
  }
}

/// Encadré date et lieu.
class _InfoCard extends StatelessWidget {
  const _InfoCard({required this.event});

  final Event event;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppDimens.spaceM),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppDimens.radiusM),
      ),
      child: Column(
        children: [
          _InfoRow(
            icon: Icons.calendar_month_rounded,
            text: '${formatDayMonth(event.date)} · ${formatTime(event.date)}',
          ),
          const SizedBox(height: AppDimens.spaceM),
          _InfoRow(
            icon: Icons.location_on_rounded,
            text: '${event.venue} · ${event.city}',
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        AccentIconBox(
          icon: icon,
          size: AppDimens.infoIconBox,
          iconSize: AppDimens.iconSizeSmall,
        ),
        const SizedBox(width: AppDimens.spaceM),
        Expanded(child: Text(text, style: AppTextStyles.label)),
      ],
    );
  }
}

/// Barre du bas : prix et bouton, ou « Entrée gratuite » si l'événement est gratuit.
class _BottomBar extends StatelessWidget {
  const _BottomBar({required this.event});

  final Event event;

  @override
  Widget build(BuildContext context) {
    final price = event.priceFrom;

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.background,
        border: Border(
          top: BorderSide(
            color: AppColors.divider,
            width: AppDimens.borderWidth,
          ),
        ),
      ),
      child: SafeArea(
        top: false,
        minimum: const EdgeInsets.all(AppDimens.screenPadding),
        child: price == null
            ? const Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(AppStrings.freeEntry, style: AppTextStyles.title),
                  SizedBox(height: AppDimens.spaceXs),
                  Text(AppStrings.noTicketNeeded, style: AppTextStyles.caption),
                ],
              )
            : Row(
                children: [
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        AppStrings.priceFromLabel,
                        style: AppTextStyles.caption,
                      ),
                      const SizedBox(height: AppDimens.spaceXs),
                      Text(formatPrice(price), style: AppTextStyles.title),
                    ],
                  ),
                  const SizedBox(width: AppDimens.spaceL),
                  Expanded(
                    child: FilledButton(
                      // shortcut: l'écran de choix des billets n'existe pas encore, à brancher dessus
                      onPressed: () {},
                      child: const Text(AppStrings.chooseTickets),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
