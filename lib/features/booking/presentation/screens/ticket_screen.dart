import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../../../core/constants/constants.dart';
import '../../../../core/router/app_router.dart';
import '../../../../shared/formatters/date_formatter.dart';
import '../../../../shared/widgets/accent_icon_box.dart';
import '../../../../shared/widgets/app_logo.dart';
import '../../../../shared/widgets/app_top_bar.dart';
import '../../../../shared/widgets/bottom_action_bar.dart';
import '../../../../shared/widgets/fade_slide_in.dart';
import '../../../../shared/widgets/not_found_screen.dart';
import '../../data/bookings_mock.dart';
import '../../data/models/booking.dart';
import '../widgets/perforated_line.dart';

class TicketScreen extends StatelessWidget {
  const TicketScreen({super.key, required this.reference});

  final String reference;

  @override
  Widget build(BuildContext context) {
    final booking = findBooking(reference);
    if (booking == null) {
      return const NotFoundScreen(message: AppStrings.bookingNotFound);
    }

    return Scaffold(
      bottomNavigationBar: BottomActionBar(
        child: FilledButton.icon(
          // shortcut: ramène à l'accueil sans rien télécharger, ajouter l'export PDF/image avec l'API des billets
          onPressed: () => context.go(AppRoutes.home),
          icon: const AccentIconBox(icon: Icons.download_rounded),
          label: const Text(AppStrings.downloadTicket),
        ),
      ),
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.all(AppDimens.screenPadding),
          children: [
            AppTopBar(
              title: AppStrings.ticketTitle,
              trailing: IconButton.filled(
                // shortcut: le partage n'est pas branché, à faire avec le partage natif du téléphone
                onPressed: () {},
                tooltip: AppStrings.share,
                icon: const Icon(Icons.share_rounded, size: AppDimens.iconSize),
                style: IconButton.styleFrom(
                  backgroundColor: AppColors.share,
                  foregroundColor: AppColors.textPrimary,
                  fixedSize: const Size.square(AppDimens.topBarButton),
                  minimumSize: const Size.square(AppDimens.topBarButton),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppDimens.radiusS),
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppDimens.spaceM),
            const FadeSlideIn(child: _ConfirmedBanner()),
            const SizedBox(height: AppDimens.spaceM),
            FadeSlideIn(order: 1, child: _TicketCard(booking: booking)),
          ],
        ),
      ),
    );
  }
}

class _ConfirmedBanner extends StatelessWidget {
  const _ConfirmedBanner();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: AppDimens.spaceS),
      decoration: BoxDecoration(
        color: AppColors.selectedSurface,
        borderRadius: BorderRadius.circular(AppDimens.radiusM),
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AccentIconBox(
            icon: Icons.check_rounded,
            size: AppDimens.iconBoxSmall,
            iconSize: AppDimens.iconSizeSmall,
          ),
          SizedBox(width: AppDimens.spaceS),
          Text(AppStrings.bookingConfirmed, style: AppTextStyles.eyebrow),
        ],
      ),
    );
  }
}

/// Le billet : photo en tête, infos, pointillés avec encoches, QR code.
class _TicketCard extends StatelessWidget {
  const _TicketCard({required this.booking});

  final Booking booking;

  @override
  Widget build(BuildContext context) {
    final event = booking.event;
    final dark = AppColors.onPrimary;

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
                        const AppLogo(),
                        const Spacer(),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppDimens.spaceM,
                            vertical: AppDimens.spaceXs,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            borderRadius: BorderRadius.circular(
                              AppDimens.radiusPill,
                            ),
                          ),
                          child: Text(
                            booking.ticket.name.toUpperCase(),
                            style: AppTextStyles.badgeMonth,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(AppDimens.spaceL),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    event.title,
                    style: AppTextStyles.headline.copyWith(color: dark),
                  ),
                  const SizedBox(height: AppDimens.spaceXs),
                  Text(
                    '${event.venue} · ${event.city}',
                    style: AppTextStyles.body.copyWith(
                      color: AppColors.ticketMuted,
                    ),
                  ),
                  const SizedBox(height: AppDimens.spaceL),
                  Row(
                    children: [
                      Expanded(
                        child: _Field(
                          label: AppStrings.dateLabel,
                          value: formatDayMonth(event.date),
                        ),
                      ),
                      Expanded(
                        child: _Field(
                          label: AppStrings.timeLabel,
                          value: formatTime(event.date),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const PerforatedLine(),
            Padding(
              padding: const EdgeInsets.all(AppDimens.spaceL),
              child: Column(
                children: [
                  // shortcut: le QR contient seulement la référence, à remplacer
                  // par le code signé fourni par l'API pour le contrôle à l'entrée
                  QrImageView(
                    data: booking.reference,
                    size: AppDimens.qrSize,
                    padding: EdgeInsets.zero,
                    eyeStyle: QrEyeStyle(
                      eyeShape: QrEyeShape.square,
                      color: dark,
                    ),
                    dataModuleStyle: QrDataModuleStyle(
                      dataModuleShape: QrDataModuleShape.square,
                      color: dark,
                    ),
                  ),
                  const SizedBox(height: AppDimens.spaceM),
                  Text(
                    '${booking.reference} · ${booking.ticket.name.toUpperCase()}',
                    style: AppTextStyles.label.copyWith(
                      color: dark,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: AppDimens.spaceXs),
                  Text(
                    AppStrings.ticketCount(booking.quantity),
                    style: AppTextStyles.caption.copyWith(
                      color: AppColors.ticketMuted,
                    ),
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

class _Field extends StatelessWidget {
  const _Field({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyles.badgeMonth.copyWith(
            color: AppColors.ticketMuted,
          ),
        ),
        const SizedBox(height: AppDimens.spaceXs),
        Text(
          value,
          style: AppTextStyles.title.copyWith(color: AppColors.onPrimary),
        ),
      ],
    );
  }
}
