import '../../core/constants/constants.dart';

/// 2000 → « 2 000 F CFA » (espaces insécables : le prix ne se coupe jamais).
String formatPrice(int amount) {
  final digits = amount.toString();
  final buffer = StringBuffer();
  for (var i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) buffer.write(' ');
    buffer.write(digits[i]);
  }
  return '$buffer ${AppStrings.currency}';
}

/// « Dès 2 000 F CFA », ou « Entrée gratuite » si [amount] est null.
String formatPriceFrom(int? amount) => amount == null
    ? AppStrings.freeEntry
    : AppStrings.priceFrom(formatPrice(amount));
