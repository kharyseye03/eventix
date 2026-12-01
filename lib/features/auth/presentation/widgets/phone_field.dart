import 'package:flutter/material.dart';

import '../../../../core/constants/constants.dart';
import '../../../../shared/formatters/senegal_phone_formatter.dart';
import '../../../../shared/widgets/accent_icon_box.dart';

/// Champ numéro de téléphone avec l'indicatif du Sénégal devant.
class PhoneField extends StatelessWidget {
  const PhoneField({super.key, required this.onChanged});

  /// Reçoit les chiffres seuls, sans espaces.
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return TextField(
      keyboardType: TextInputType.phone,
      autofillHints: const [AutofillHints.telephoneNumberNational],
      inputFormatters: [SenegalPhoneFormatter()],
      style: AppTextStyles.input,
      onChanged: (text) => onChanged(text.replaceAll(' ', '')),
      decoration: const InputDecoration(
        hintText: AppStrings.phoneHint,
        // shortcut: indicatif fixé au Sénégal, sans sélecteur de pays, à remplacer si d'autres pays arrivent
        prefixIcon: Padding(
          padding: EdgeInsets.only(
            left: AppDimens.spaceM,
            right: AppDimens.spaceM,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(AppStrings.senegalFlag, style: AppTextStyles.input),
              SizedBox(width: AppDimens.spaceS),
              Text(AppStrings.senegalDialCode, style: AppTextStyles.input),
              SizedBox(width: AppDimens.spaceS),
              AccentIconBox(
                icon: Icons.expand_more_rounded,
                size: AppDimens.iconBoxSmall,
                iconSize: AppDimens.iconSizeSmall,
              ),
              SizedBox(width: AppDimens.spaceM),
              SizedBox(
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
