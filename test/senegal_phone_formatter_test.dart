import 'package:eventix/shared/formatters/senegal_phone_formatter.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('formate par groupes 2-3-2-2', () {
    expect(formatSenegalPhone('77'), '77');
    expect(formatSenegalPhone('7712'), '77 12');
    expect(formatSenegalPhone('771234567'), '77 123 45 67');
  });

  test('valide uniquement 9 chiffres commençant par 7', () {
    expect(isValidSenegalMobile('771234567'), isTrue);
    expect(isValidSenegalMobile('77123456'), isFalse);
    expect(isValidSenegalMobile('331234567'), isFalse);
  });

  test('le formatter retire les non-chiffres et coupe à 9', () {
    final result = SenegalPhoneFormatter().formatEditUpdate(
      TextEditingValue.empty,
      const TextEditingValue(text: '+221 77-123-45-67-99'),
    );
    // « +221 » fait partie de la saisie collée : les 9 premiers chiffres sont gardés
    expect(result.text, '22 177 12 34');
  });
}
