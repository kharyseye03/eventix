import 'package:eventix/core/constants/constants.dart';
import 'package:eventix/shared/formatters/price_formatter.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const nbsp = ' ';

  test('groupe les milliers avec des espaces insécables', () {
    expect(formatPrice(500), '500${nbsp}F CFA');
    expect(formatPrice(2000), '2${nbsp}000${nbsp}F CFA');
    expect(formatPrice(1250000), '1${nbsp}250${nbsp}000${nbsp}F CFA');
  });

  test('« Dès … » ou « Entrée gratuite »', () {
    expect(formatPriceFrom(2000), 'Dès 2${nbsp}000${nbsp}F CFA');
    expect(formatPriceFrom(null), AppStrings.freeEntry);
  });
}
