import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/constants.dart';
import '../../../../core/router/app_router.dart';
import '../../../../shared/widgets/fade_slide_in.dart';
import '../../../../shared/widgets/hero_layout.dart';
import '../../../../shared/widgets/primary_button.dart';
import '../../data/session_mock.dart';
import '../widgets/otp_input.dart';
import '../widgets/resend_countdown.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key, required this.phone});

  /// Numéro affiché, déjà formaté (« +221 77 123 45 67 »).
  final String phone;

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  static const _codeLength = 6;
  String _code = '';

  @override
  Widget build(BuildContext context) {
    return HeroLayout(
      image: AppAssets.authHero,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const FadeSlideIn(
            child: Text(AppStrings.otpEyebrow, style: AppTextStyles.eyebrow),
          ),
          const SizedBox(height: AppDimens.spaceS),
          const FadeSlideIn(
            order: 1,
            child: Text(AppStrings.otpTitle, style: AppTextStyles.headline),
          ),
          const SizedBox(height: AppDimens.spaceS),
          FadeSlideIn(
            order: 2,
            child: Text(
              // Espaces insécables : le numéro ne se coupe pas en fin de ligne
              AppStrings.otpSentTo(widget.phone.replaceAll(' ', ' ')),
              style: AppTextStyles.body,
            ),
          ),
          const SizedBox(height: AppDimens.spaceL),
          FadeSlideIn(
            order: 3,
            child: OtpInput(
              length: _codeLength,
              onChanged: (code) => setState(() => _code = code),
            ),
          ),
          const SizedBox(height: AppDimens.spaceL),
          FadeSlideIn(
            order: 4,
            child: Center(
              // shortcut: aucun SMS n'est renvoyé, brancher l'API d'envoi du code ici
              child: ResendCountdown(onResend: () {}),
            ),
          ),
        ],
      ),
      action: FadeSlideIn(
        order: 5,
        child: PrimaryButton(
          label: AppStrings.otpCta,
          // shortcut: n'importe quel code à 6 chiffres est accepté, brancher l'API de vérification ici.
          // go (et non push) : on ne revient pas à la connexion avec le bouton retour
          onPressed: _code.length == _codeLength
              ? () {
                  signedInPhone = widget.phone;
                  context.go(AppRoutes.home);
                }
              : null,
        ),
      ),
    );
  }
}
