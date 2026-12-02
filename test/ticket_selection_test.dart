import 'package:eventix/core/constants/constants.dart';
import 'package:eventix/core/theme/app_theme.dart';
import 'package:eventix/features/booking/presentation/screens/ticket_selection_screen.dart';
import 'package:eventix/features/events/data/models/event.dart';
import 'package:eventix/shared/formatters/price_formatter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> _pump(WidgetTester tester, String eventId) async {
  // Écran haut : toute la liste tient sans défilement
  tester.view.physicalSize = const Size(1080, 4000);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      theme: AppTheme.dark,
      home: TicketSelectionScreen(eventId: eventId),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('le total suit la quantité et la catégorie choisie', (tester) async {
    // Nuit électrique : Standard 2 000, Premium 5 000, VIP 10 000
    await _pump(tester, 'nuit-electrique');
    expect(find.text(AppStrings.ticketsExclFees(1)), findsOneWidget);
    expect(find.text(formatPrice(2000)), findsNWidgets(2)); // carte + total

    await tester.tap(find.byTooltip(AppStrings.addTicket));
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.ticketsExclFees(2)), findsOneWidget);
    expect(find.text(formatPrice(4000)), findsOneWidget);

    // Changer de catégorie remet la quantité à 1
    await tester.tap(find.text('VIP'));
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.ticketsExclFees(1)), findsOneWidget);
    expect(find.text(formatPrice(10000)), findsNWidgets(2));
  });

  testWidgets('la quantité reste entre 1 et le plafond', (tester) async {
    await _pump(tester, 'nuit-electrique');
    final remove = find.byTooltip(AppStrings.removeTicket);
    final add = find.byTooltip(AppStrings.addTicket);

    await tester.tap(remove);
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.ticketsSelected(1)), findsOneWidget);

    for (var i = 0; i < maxTicketsPerOrder + 3; i++) {
      await tester.tap(add);
      await tester.pump();
    }
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.ticketsSelected(maxTicketsPerOrder)), findsOneWidget);
  });

  testWidgets('événement gratuit : rien à acheter', (tester) async {
    await _pump(tester, 'festival-des-arts');
    expect(find.text(AppStrings.eventNotFound), findsOneWidget);
  });
}
