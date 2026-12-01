import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/constants.dart';
import '../../../../core/router/app_router.dart';
import '../../../../shared/formatters/price_formatter.dart';
import '../../../../shared/widgets/app_top_bar.dart';
import '../../../../shared/widgets/bottom_action_bar.dart';
import '../../../../shared/widgets/fade_slide_in.dart';
import '../../../../shared/widgets/not_found_screen.dart';
import '../../../events/data/events_mock.dart';
import '../../../events/data/models/event.dart';
import '../widgets/booking_steps.dart';
import '../widgets/event_summary_card.dart';
import '../widgets/ticket_option_card.dart';

class TicketSelectionScreen extends StatefulWidget {
  const TicketSelectionScreen({super.key, required this.eventId});

  final String eventId;

  @override
  State<TicketSelectionScreen> createState() => _TicketSelectionScreenState();
}

class _TicketSelectionScreenState extends State<TicketSelectionScreen> {
  late final Event? _event = findEventById(widget.eventId);

  // Le billet le moins cher est présélectionné, comme sur la maquette
  int _selectedIndex = 0;
  int _quantity = 1;

  void _select(int index) {
    if (index == _selectedIndex) return;
    setState(() {
      _selectedIndex = index;
      _quantity = 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    final event = _event;
    // Événement inconnu ou gratuit : il n'y a rien à acheter
    if (event == null || event.ticketTypes.isEmpty) {
      return const NotFoundScreen(message: AppStrings.eventNotFound);
    }

    final ticket = event.ticketTypes[_selectedIndex];

    return Scaffold(
      bottomNavigationBar: PriceActionBar(
        caption: AppStrings.ticketsExclFees(_quantity),
        price: formatPrice(ticket.price * _quantity),
        actionLabel: AppStrings.continueLabel,
        onAction: () =>
            context.push(AppRoutes.checkoutFor(event.id, ticket.id, _quantity)),
      ),
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.all(AppDimens.screenPadding),
          children: [
            const AppTopBar(title: AppStrings.ticketsTitle),
            const SizedBox(height: AppDimens.spaceL),
            const FadeSlideIn(child: BookingSteps(current: 0)),
            const SizedBox(height: AppDimens.spaceL),
            FadeSlideIn(order: 1, child: EventSummaryCard(event: event)),
            const SizedBox(height: AppDimens.spaceL),
            const FadeSlideIn(
              order: 2,
              child: Text(
                AppStrings.ticketsHeadline,
                style: AppTextStyles.headline,
              ),
            ),
            const SizedBox(height: AppDimens.spaceS),
            const FadeSlideIn(
              order: 2,
              child: Text(
                AppStrings.ticketsSubtitle,
                style: AppTextStyles.body,
              ),
            ),
            const SizedBox(height: AppDimens.spaceL),
            for (var i = 0; i < event.ticketTypes.length; i++) ...[
              FadeSlideIn(
                order: 3 + i,
                child: TicketOptionCard(
                  ticket: event.ticketTypes[i],
                  selected: i == _selectedIndex,
                  quantity: _quantity,
                  onSelect: () => _select(i),
                  onQuantityChanged: (value) =>
                      setState(() => _quantity = value),
                ),
              ),
              const SizedBox(height: AppDimens.spaceM),
            ],
          ],
        ),
      ),
    );
  }
}
