import 'package:eventix/core/constants/constants.dart';
import 'package:eventix/core/router/app_router.dart';
import 'package:eventix/features/booking/data/bookings_mock.dart';
import 'package:eventix/features/events/data/events_mock.dart';
import 'package:eventix/features/events/data/favorites_mock.dart';
import 'package:eventix/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> _open(WidgetTester tester, String location) async {
  tester.view.physicalSize = const Size(1080, 4500);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(const EventixApp());
  appRouter.go(location);
  await tester.pumpAndSettle();
}

void main() {
  setUp(() {
    favoriteEventIds.value = {};
    bookings.value = [];
  });

  testWidgets('Favoris : vide, puis rempli avec compteurs', (tester) async {
    await _open(tester, AppRoutes.favorites);
    expect(find.text(AppStrings.favoritesEmpty), findsOneWidget);

    toggleFavorite('nuit-electrique'); // festival
    toggleFavorite('jazz-sous-les-etoiles'); // concert
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.favoritesSubtitle(2)), findsOneWidget);
    expect(find.text(AppStrings.withCount(AppStrings.categoryAll, 2)), findsOneWidget);
    expect(find.text(AppStrings.withCount(AppStrings.categoryConcerts, 1)), findsOneWidget);
    // Aucun spectacle en favori : pas de pastille
    expect(find.textContaining(AppStrings.categoryShows), findsNothing);
    expect(find.text('Jazz sous les étoiles'), findsOneWidget);
  });

  testWidgets('Billets : un achat apparaît dans « À venir »', (tester) async {
    await _open(tester, AppRoutes.tickets);
    expect(find.text(AppStrings.noUpcomingTickets), findsOneWidget);

    final event = findEventById('nuit-electrique')!;
    createBooking(event: event, ticket: event.ticketTypes.first, quantity: 1);
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.withCount(AppStrings.upcomingTab, 1)), findsOneWidget);
    expect(find.text(AppStrings.bookingTickets(1, 'Standard')), findsOneWidget);
    expect(find.text(AppStrings.viewTicket), findsOneWidget);
  });
}
