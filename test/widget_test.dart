import 'package:eventix/core/constants/constants.dart';
import 'package:eventix/features/auth/presentation/screens/otp_screen.dart';
import 'package:eventix/features/auth/presentation/screens/phone_login_screen.dart';
import 'package:eventix/features/events/presentation/screens/home_screen.dart';
import 'package:eventix/features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:eventix/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets("L'app démarre sur l'onboarding avec le thème sombre", (tester) async {
    await tester.pumpWidget(const EventixApp());
    await tester.pumpAndSettle();

    expect(find.byType(OnboardingScreen), findsOneWidget);
    expect(find.text(AppStrings.onboardingCta), findsOneWidget);

    final context = tester.element(find.byType(OnboardingScreen));
    expect(Theme.of(context).scaffoldBackgroundColor, AppColors.background);
  });

  testWidgets('Onboarding → téléphone → code SMS', (tester) async {
    // Taille d'un téléphone (360×800 dp) plutôt que le 800×600 par défaut
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const EventixApp());
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text(AppStrings.onboardingCta));
    await tester.tap(find.text(AppStrings.onboardingCta));
    await tester.pumpAndSettle();
    expect(find.byType(PhoneLoginScreen), findsOneWidget);

    // Bouton inactif tant que le numéro est incomplet
    await tester.enterText(find.byType(TextField), '7712');
    await tester.pump();
    await tester.ensureVisible(find.text(AppStrings.phoneCta));
    await tester.tap(find.text(AppStrings.phoneCta));
    await tester.pumpAndSettle();
    expect(find.byType(OtpScreen), findsNothing);

    await tester.enterText(find.byType(TextField), '771234567');
    await tester.pump();
    await tester.ensureVisible(find.text(AppStrings.phoneCta));
    await tester.tap(find.text(AppStrings.phoneCta));
    await tester.pumpAndSettle();

    expect(find.byType(OtpScreen), findsOneWidget);
    // Le numéro est affiché avec des espaces insécables
    final phone = '+221 77 123 45 67'.replaceAll(' ', ' ');
    expect(find.text(AppStrings.otpSentTo(phone)), findsOneWidget);

    // Code SMS → accueil
    await tester.enterText(find.byType(TextField), '248610');
    await tester.pump();
    await tester.ensureVisible(find.text(AppStrings.otpCta));
    await tester.tap(find.text(AppStrings.otpCta));
    await tester.pumpAndSettle();
    expect(find.byType(HomeScreen), findsOneWidget);

    // Le filtre « Festivals » masque les concerts
    expect(find.text('Jazz sous les étoiles'), findsOneWidget);
    await tester.tap(find.text(AppStrings.categoryFestivals));
    await tester.pumpAndSettle();
    expect(find.text('Jazz sous les étoiles'), findsNothing);
    expect(find.text('Nuit électrique'), findsOneWidget);
  });
}
