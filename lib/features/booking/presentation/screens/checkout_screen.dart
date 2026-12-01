import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/constants.dart';
import '../../../../core/router/app_router.dart';
import '../../../../shared/formatters/price_formatter.dart';
import '../../../../shared/formatters/senegal_phone_formatter.dart';
import '../../../../shared/widgets/accent_icon_box.dart';
import '../../../../shared/widgets/app_top_bar.dart';
import '../../../../shared/widgets/bottom_action_bar.dart';
import '../../../../shared/widgets/fade_slide_in.dart';
import '../../../../shared/widgets/not_found_screen.dart';
import '../../../../shared/widgets/phone_field.dart';
import '../../../../shared/widgets/primary_button.dart';
import '../../../events/data/events_mock.dart';
import '../../../events/data/models/event.dart';
import '../../data/bookings_mock.dart';
import '../../data/models/booking.dart';
import '../widgets/booking_steps.dart';
import '../widgets/event_summary_card.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({
    super.key,
    required this.eventId,
    required this.ticketId,
    required this.quantity,
  });

  final String eventId;
  final String ticketId;
  final int quantity;

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  String _phoneDigits = '';

  @override
  Widget build(BuildContext context) {
    final event = findEventById(widget.eventId);
    final ticket = event?.ticketTypes
        .where((t) => t.id == widget.ticketId)
        .firstOrNull;
    // Lien incomplet ou modifié à la main : on ne paie pas n'importe quoi
    if (event == null ||
        ticket == null ||
        widget.quantity < 1 ||
        widget.quantity > maxTicketsPerOrder) {
      return const NotFoundScreen(message: AppStrings.eventNotFound);
    }

    final subtotal = ticket.price * widget.quantity;
    final total = subtotal + serviceFeeFor(subtotal);

    return Scaffold(
      bottomNavigationBar: BottomActionBar(
        child: PrimaryButton(
          label: AppStrings.pay(formatPrice(total)),
          icon: Icons.lock_rounded,
          iconColor: AppColors.secure,
          onPressed: isValidSenegalMobile(_phoneDigits)
              ? () => _pay(event, ticket)
              : null,
        ),
      ),
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.all(AppDimens.screenPadding),
          children: [
            const AppTopBar(title: AppStrings.checkoutTitle),
            const SizedBox(height: AppDimens.spaceL),
            const FadeSlideIn(child: BookingSteps(current: 1)),
            const SizedBox(height: AppDimens.spaceL),
            FadeSlideIn(order: 1, child: EventSummaryCard(event: event)),
            const SizedBox(height: AppDimens.spaceL),
            const FadeSlideIn(
              order: 2,
              child: Text(
                AppStrings.checkoutHeadline,
                style: AppTextStyles.headline,
              ),
            ),
            const SizedBox(height: AppDimens.spaceM),
            FadeSlideIn(
              order: 3,
              child: _OrderSummary(
                ticketLine: AppStrings.ticketLine(widget.quantity, ticket.name),
                subtotal: subtotal,
                fee: serviceFeeFor(subtotal),
                total: total,
              ),
            ),
            const SizedBox(height: AppDimens.spaceL),
            const FadeSlideIn(
              order: 4,
              child: Text(
                AppStrings.paymentQuestion,
                style: AppTextStyles.title,
              ),
            ),
            const SizedBox(height: AppDimens.spaceM),
            const FadeSlideIn(order: 4, child: _PaymentMethodCard()),
            const SizedBox(height: AppDimens.spaceL),
            FadeSlideIn(
              order: 5,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(AppStrings.phoneLabel, style: AppTextStyles.label),
                  const SizedBox(height: AppDimens.spaceS),
                  PhoneField(
                    simple: true,
                    onChanged: (digits) =>
                        setState(() => _phoneDigits = digits),
                  ),
                  const SizedBox(height: AppDimens.spaceM),
                  const Center(
                    child: Text(
                      AppStrings.paymentConfirmHint,
                      style: AppTextStyles.caption,
                      textAlign: TextAlign.center,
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

  void _pay(Event event, TicketType ticket) {
    // shortcut: aucun paiement réel, la réservation est créée tout de suite ;
    // brancher l'API Wave et attendre la confirmation avant de créer le billet
    final booking = createBooking(
      event: event,
      ticket: ticket,
      quantity: widget.quantity,
    );
    // go : le retour depuis le billet ne doit pas ramener au paiement
    context.go(AppRoutes.ticketFor(booking.reference));
  }
}

/// Détail du montant : billets, frais, total.
class _OrderSummary extends StatelessWidget {
  const _OrderSummary({
    required this.ticketLine,
    required this.subtotal,
    required this.fee,
    required this.total,
  });

  final String ticketLine;
  final int subtotal;
  final int fee;
  final int total;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppDimens.spaceM),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppDimens.radiusM),
      ),
      child: Column(
        children: [
          _line(ticketLine, formatPrice(subtotal), AppTextStyles.label),
          const SizedBox(height: AppDimens.spaceM),
          _line(AppStrings.serviceFee, formatPrice(fee), AppTextStyles.caption),
          const Divider(color: AppColors.divider, height: AppDimens.spaceXl),
          Row(
            children: [
              const Expanded(
                child: Text(
                  AppStrings.totalToPay,
                  style: AppTextStyles.itemTitle,
                ),
              ),
              Text(
                formatPrice(total),
                style: AppTextStyles.title.copyWith(color: AppColors.primary),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _line(String label, String amount, TextStyle style) => Row(
    children: [
      Expanded(child: Text(label, style: style)),
      Text(amount, style: style),
    ],
  );
}

// shortcut: Wave est le seul moyen de paiement, affiché comme déjà choisi ;
// à transformer en liste (Orange Money, Free Money…) quand d'autres seront branchés
class _PaymentMethodCard extends StatelessWidget {
  const _PaymentMethodCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppDimens.spaceM),
      decoration: BoxDecoration(
        color: AppColors.selectedSurface,
        borderRadius: BorderRadius.circular(AppDimens.radiusM),
        border: Border.all(
          color: AppColors.primary,
          width: AppDimens.borderWidth,
        ),
      ),
      child: const Row(
        children: [
          AccentIconBox(
            icon: Icons.check_rounded,
            color: AppColors.success,
            size: AppDimens.infoIconBox,
            iconSize: AppDimens.iconSizeSmall,
          ),
          SizedBox(width: AppDimens.spaceM),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(AppStrings.mobileMoney, style: AppTextStyles.itemTitle),
                Text(AppStrings.wave, style: AppTextStyles.caption),
              ],
            ),
          ),
          AccentIconBox(icon: Icons.smartphone_rounded),
        ],
      ),
    );
  }
}
