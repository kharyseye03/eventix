import 'package:flutter/material.dart';

import '../../core/constants/constants.dart';
import '../formatters/senegal_phone_formatter.dart';

/// Champ numéro de téléphone avec l'indicatif du Sénégal devant.
class PhoneField extends StatelessWidget {
  const PhoneField({super.key, required this.onChanged, this.simple = false});

  /// Reçoit les chiffres seuls, sans espaces.
  final ValueChanged<String> onChanged;

  /// Indicatif seul, sans drapeau (champ du paiement sur la maquette).
  final bool simple;

  @override
  Widget build(BuildContext context) {
    return TextField(
      keyboardType: TextInputType.phone,
      autofillHints: const [AutofillHints.telephoneNumberNational],
      inputFormatters: [SenegalPhoneFormatter()],
      style: AppTextStyles.input,
      onChanged: (text) => onChanged(text.replaceAll(' ', '')),
      decoration: InputDecoration(
        hintText: AppStrings.phoneHint,
        // shortcut: indicatif fixé au Sénégal, sans sélecteur de pays, à remplacer si d'autres pays arrivent
        prefixIcon: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppDimens.spaceM),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (!simple) ...[
                const Text(AppStrings.senegalFlag, style: AppTextStyles.input),
                const SizedBox(width: AppDimens.spaceS),
              ],
              const Text(
                AppStrings.senegalDialCode,
                style: AppTextStyles.input,
              ),
              const SizedBox(width: AppDimens.spaceM),
              const SizedBox(
                height: AppDimens.dividerHeight,
                child: VerticalDivider(
                  width: AppDimens.borderWidth,
                  color: AppColors.divider,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
