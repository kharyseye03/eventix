import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/constants.dart';
import '../../../../core/router/app_router.dart';
import '../../../../shared/formatters/senegal_phone_formatter.dart';
import '../../../../shared/widgets/fade_slide_in.dart';
import '../../../../shared/widgets/hero_layout.dart';
import '../../../../shared/widgets/primary_button.dart';
import '../widgets/phone_field.dart';

class PhoneLoginScreen extends StatefulWidget {
  const PhoneLoginScreen({super.key});

  @override
  State<PhoneLoginScreen> createState() => _PhoneLoginScreenState();
}

class _PhoneLoginScreenState extends State<PhoneLoginScreen> {
  String _digits = '';

  void _sendCode() {
    // shortcut: aucun SMS n'est envoyé, brancher l'API d'envoi du code ici
    final phone =
        '${AppStrings.senegalDialCode} ${formatSenegalPhone(_digits)}';
    context.push(AppRoutes.otp, extra: phone);
  }

  @override
  Widget build(BuildContext context) {
    return HeroLayout(
      image: AppAssets.authHero,
      heroFraction: AppDimens.authHeroFraction,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const FadeSlideIn(
            child: Text(AppStrings.phoneEyebrow, style: AppTextStyles.eyebrow),
          ),
          const SizedBox(height: AppDimens.spaceS),
          const FadeSlideIn(
            order: 1,
            child: Text(AppStrings.phoneTitle, style: AppTextStyles.headline),
          ),
          const SizedBox(height: AppDimens.spaceM),
          const FadeSlideIn(
            order: 2,
            child: Text(AppStrings.phoneSubtitle, style: AppTextStyles.body),
          ),
          const SizedBox(height: AppDimens.spaceL),
          FadeSlideIn(
            order: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(AppStrings.phoneLabel, style: AppTextStyles.label),
                const SizedBox(height: AppDimens.spaceS),
                PhoneField(
                  onChanged: (digits) => setState(() => _digits = digits),
                ),
              ],
            ),
          ),
        ],
      ),
      action: FadeSlideIn(
        order: 4,
        child: PrimaryButton(
          label: AppStrings.phoneCta,
          onPressed: isValidSenegalMobile(_digits) ? _sendCode : null,
        ),
      ),
    );
  }
}
