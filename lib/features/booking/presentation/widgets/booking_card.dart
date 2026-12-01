import 'package:flutter/material.dart';

import '../../../../core/constants/constants.dart';
import '../../../../shared/formatters/date_formatter.dart';
import '../../../../shared/widgets/accent_icon_box.dart';
import '../../../events/presentation/widgets/date_badge.dart';
import '../../data/models/booking.dart';
import 'perforated_line.dart';

/// Billet résumé dans « Mes billets » : photo, infos, référence et accès au billet.
class BookingCard extends StatelessWidget {
  const BookingCard({super.key, required this.booking, required this.onOpen});

  final Booking booking;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final event = booking.event;
    const dark = AppColors.onPrimary;
    const muted = TextStyle(color: AppColors.ticketMuted);

    return ClipRRect(
      borderRadius: BorderRadius.circular(AppDimens.radiusL),
      child: ColoredBox(
        color: AppColors.ticketPaper,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: AppDimens.ticketBannerHeight,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(event.image, fit: BoxFit.cover),
                  Padding(
                    padding: const EdgeInsets.all(AppDimens.spaceM),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        DateBadge(date: event.date),
                        const Spacer(),
                        const _ConfirmedPill(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(AppDimens.spaceM),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    event.title,
                    style: AppTextStyles.cardTitle.copyWith(color: dark),
                  ),
                  const SizedBox(height: AppDimens.spaceXs),
                  Text(
                    '${event.venue} · ${event.city}',
                    style: AppTextStyles.caption.merge(muted),
                  ),
                  const SizedBox(height: AppDimens.spaceS),
                  Row(
                    children: [
                      const AccentIconBox(
                        icon: Icons.calendar_month_rounded,
                        size: AppDimens.iconBoxSmall,
                        iconSize: AppDimens.iconSizeSmall,
                      ),
                      const SizedBox(width: AppDimens.spaceS),
                      Text(
                        '${formatDayMonth(event.date)} · ${formatTime(event.date)}',
                        style: AppTextStyles.label.copyWith(color: dark),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const PerforatedLine(),
            Padding(
              padding: const EdgeInsets.all(AppDimens.spaceM),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          booking.reference,
                          style: AppTextStyles.caption.merge(muted),
                        ),
                        Text(
                          AppStrings.bookingTickets(
                            booking.quantity,
                            booking.ticket.name,
                          ),
                          style: AppTextStyles.itemTitle.copyWith(color: dark),
                        ),
                      ],
                    ),
                  ),
                  // Bouton sans flèche, comme sur la maquette
                  FilledButton(
                    onPressed: onOpen,
                    style: FilledButton.styleFrom(
                      minimumSize: const Size(0, AppDimens.actionButton),
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppDimens.spaceL,
                      ),
                    ),
                    child: const Text(AppStrings.viewTicket),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ConfirmedPill extends StatelessWidget {
  const _ConfirmedPill();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimens.spaceS,
        vertical: AppDimens.spaceXs,
      ),
      // Pastille vert sombre et texte vert, comme sur la maquette
      decoration: BoxDecoration(
        color: AppColors.successSurface,
        borderRadius: BorderRadius.circular(AppDimens.radiusPill),
        border: Border.all(
          color: AppColors.success,
          width: AppDimens.borderWidth,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const AccentIconBox(
            icon: Icons.check_rounded,
            color: AppColors.success,
            size: AppDimens.iconSizeSmall,
            iconSize: AppDimens.iconSizeSmall,
          ),
          const SizedBox(width: AppDimens.spaceXs),
          Text(
            AppStrings.confirmed,
            style: AppTextStyles.badgeMonth.copyWith(color: AppColors.success),
          ),
        ],
      ),
    );
  }
}
