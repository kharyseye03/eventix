import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/constants.dart';
import '../../../../core/router/app_router.dart';
import '../../../../shared/widgets/fade_slide_in.dart';
import '../../../../shared/widgets/info_note.dart';
import '../../../../shared/widgets/page_header.dart';
import '../../data/bookings_mock.dart';
import '../widgets/booking_card.dart';

class MyTicketsScreen extends StatefulWidget {
  const MyTicketsScreen({super.key});

  @override
  State<MyTicketsScreen> createState() => _MyTicketsScreenState();
}

class _MyTicketsScreenState extends State<MyTicketsScreen> {
  bool _showPast = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        // Se met à jour dès qu'un achat est fait, même si l'onglet était déjà ouvert
        child: ValueListenableBuilder(
          valueListenable: bookings,
          builder: (context, all, _) {
            final upcoming = all.where((b) => b.isUpcoming).toList()
              ..sort((a, b) => a.event.date.compareTo(b.event.date));
            final past = all.where((b) => !b.isUpcoming).toList()
              ..sort((a, b) => b.event.date.compareTo(a.event.date));
            final shown = _showPast ? past : upcoming;

            return ListView(
              padding: const EdgeInsets.all(AppDimens.screenPadding),
              children: [
                const FadeSlideIn(
                  child: PageHeader(
                    title: AppStrings.myTicketsTitle,
                    subtitle: AppStrings.myTicketsSubtitle,
                    icon: Icons.confirmation_number_rounded,
                    iconColor: AppColors.accent,
                  ),
                ),
                const SizedBox(height: AppDimens.spaceL),
                FadeSlideIn(
                  order: 1,
                  child: _SegmentedTabs(
                    upcomingCount: upcoming.length,
                    pastCount: past.length,
                    showPast: _showPast,
                    onChanged: (value) => setState(() => _showPast = value),
                  ),
                ),
                const SizedBox(height: AppDimens.spaceL),
                if (shown.isEmpty)
                  Text(
                    _showPast
                        ? AppStrings.noPastTickets
                        : AppStrings.noUpcomingTickets,
                    style: AppTextStyles.body,
                  ),
                for (final (i, booking) in shown.indexed) ...[
                  FadeSlideIn(
                    order: 2 + i,
                    child: BookingCard(
                      booking: booking,
                      onOpen: () =>
                          context.push(AppRoutes.ticketFor(booking.reference)),
                    ),
                  ),
                  const SizedBox(height: AppDimens.spaceM),
                ],
                const SizedBox(height: AppDimens.spaceS),
                const Text(AppStrings.dayJTitle, style: AppTextStyles.title),
                const SizedBox(height: AppDimens.spaceM),
                const InfoNote(
                  icon: Icons.smartphone_rounded,
                  title: AppStrings.dayJNoteTitle,
                  message: AppStrings.dayJNoteMessage,
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

/// Bascule « À venir (n) » / « Passés (n) ».
class _SegmentedTabs extends StatelessWidget {
  const _SegmentedTabs({
    required this.upcomingCount,
    required this.pastCount,
    required this.showPast,
    required this.onChanged,
  });

  final int upcomingCount;
  final int pastCount;
  final bool showPast;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppDimens.spaceXs),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppDimens.radiusM),
      ),
      child: Row(
        children: [
          _segment(
            context,
            AppStrings.withCount(AppStrings.upcomingTab, upcomingCount),
            !showPast,
            () => onChanged(false),
          ),
          _segment(
            context,
            AppStrings.withCount(AppStrings.pastTab, pastCount),
            showPast,
            () => onChanged(true),
          ),
        ],
      ),
    );
  }

  Widget _segment(
    BuildContext context,
    String label,
    bool selected,
    VoidCallback onTap,
  ) {
    return Expanded(
      child: Semantics(
        selected: selected,
        button: true,
        child: GestureDetector(
          onTap: onTap,
          child: AnimatedContainer(
            duration: AppDurations.resolve(context, AppDurations.normal),
            height: AppDimens.chipHeight,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: selected ? AppColors.primary : Colors.transparent,
              borderRadius: BorderRadius.circular(AppDimens.radiusS),
            ),
            child: Text(
              label,
              style: AppTextStyles.label.copyWith(
                color: selected ? AppColors.onPrimary : AppColors.textSecondary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
