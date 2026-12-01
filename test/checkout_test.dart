import 'package:eventix/core/constants/constants.dart';
import 'package:eventix/core/router/app_router.dart';
import 'package:eventix/features/booking/data/bookings_mock.dart';
import 'package:eventix/features/booking/presentation/screens/ticket_screen.dart';
import 'package:eventix/main.dart';
import 'package:eventix/shared/formatters/price_formatter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> _open(WidgetTester tester, String location) async {
  // Écran haut : tout tient sans défilement
  tester.view.physicalSize = const Size(1080, 4500);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(const EventixApp());
  appRouter.go(location);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('paiement : total avec frais, puis billet avec QR', (tester) async {
    // 2 × Standard à 2 000 = 4 000, frais 10 % = 400
    await _open(tester, AppRoutes.checkoutFor('nuit-electrique', 'standard', 2));
    expect(find.text(formatPrice(4000)), findsOneWidget);
    expect(find.text(formatPrice(400)), findsOneWidget);
    expect(find.text(AppStrings.pay(formatPrice(4400))), findsOneWidget);

    // Sans numéro valide, le paiement ne part pas
    await tester.tap(find.text(AppStrings.pay(formatPrice(4400))));
    await tester.pumpAndSettle();
    expect(find.byType(TicketScreen), findsNothing);

    await tester.enterText(find.byType(TextField), '771234567');
    await tester.pump();
    await tester.tap(find.text(AppStrings.pay(formatPrice(4400))));
    await tester.pumpAndSettle();

    expect(find.byType(TicketScreen), findsOneWidget);
    expect(find.text(AppStrings.bookingConfirmed), findsOneWidget);
    expect(find.text(AppStrings.ticketCount(2)), findsOneWidget);
    expect(bookings.value.last.total, 4400);
  });

  testWidgets('lien de paiement modifié : rien à payer', (tester) async {
    await _open(tester, AppRoutes.checkoutFor('nuit-electrique', 'standard', 99));
    expect(find.text(AppStrings.eventNotFound), findsOneWidget);
  });

  testWidgets('billet inconnu : message au lieu d\'un plantage', (tester) async {
    await _open(tester, AppRoutes.ticketFor('EV-0000-00000'));
    expect(find.text(AppStrings.bookingNotFound), findsOneWidget);
  });
}
