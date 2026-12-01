/// Tous les textes de l'app.
abstract final class AppStrings {
  static const String appName = 'Eventix';

  // Onboarding
  static const String onboardingEyebrow = "L'ÉMOTION, EN VRAI.";
  static const String onboardingTitle =
      'Le monde de vos événements à portée de main.';
  static const String onboardingSubtitle =
      'Concerts, festivals, spectacles.\nVotre prochaine vibration commence ici.';
  static const String onboardingCta = 'Commencer';

  // Connexion par téléphone
  static const String phoneEyebrow = 'CONNEXION PAR TÉLÉPHONE';
  static const String phoneTitle = 'Réservez. Retrouvez-vous. Vibrez.';
  static const String phoneSubtitle =
      'Entrez votre numéro pour recevoir un code\net retrouver votre compte Eventix.';
  static const String phoneLabel = 'Numéro de téléphone';
  static const String phoneHint = '77 000 00 00';
  static const String senegalFlag = '🇸🇳';
  static const String senegalDialCode = '+221';
  static const String phoneCta = 'Recevoir le code';

  // Vérification SMS
  static const String otpEyebrow = 'VÉRIFICATION SMS';
  static const String otpTitle = 'Un code, et vous y êtes.';
  static String otpSentTo(String phone) =>
      'Saisissez le code à 6 chiffres envoyé au $phone';
  static const String otpNotReceived = 'Code non reçu ?';
  static String otpResendIn(String time) => 'Renvoyer dans $time';
  static const String otpResend = 'Renvoyer le code';
  static const String otpCta = 'Vérifier et me connecter';
}
