import 'package:flutter/widgets.dart';

/// Durées d'animation : courtes et discrètes.
abstract final class AppDurations {
  static const Duration fast = Duration(milliseconds: 150);
  static const Duration normal = Duration(milliseconds: 250);
  static const Duration slow = Duration(milliseconds: 400);

  /// Décalage entre deux éléments qui apparaissent l'un après l'autre.
  static const Duration stagger = Duration(milliseconds: 80);

  /// Délai avant de pouvoir redemander un code SMS.
  static const Duration otpResend = Duration(seconds: 30);

  /// Renvoie [duration], ou zéro si le téléphone demande de réduire les animations.
  static Duration resolve(BuildContext context, Duration duration) {
    return MediaQuery.disableAnimationsOf(context) ? Duration.zero : duration;
  }
}
