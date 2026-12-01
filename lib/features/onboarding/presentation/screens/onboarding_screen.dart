import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/constants.dart';
import '../../../../core/router/app_router.dart';
import '../../../../shared/widgets/fade_slide_in.dart';
import '../../../../shared/widgets/hero_layout.dart';
import '../../../../shared/widgets/primary_button.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return HeroLayout(
      image: AppAssets.onboardingHero,
      heroFraction: AppDimens.onboardingHeroFraction,
      content: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FadeSlideIn(
            child: Text(
              AppStrings.onboardingEyebrow,
              style: AppTextStyles.eyebrow,
            ),
          ),
          SizedBox(height: AppDimens.spaceS),
          FadeSlideIn(
            order: 1,
            child: Text(
              AppStrings.onboardingTitle,
              style: AppTextStyles.headline,
            ),
          ),
          SizedBox(height: AppDimens.spaceM),
          FadeSlideIn(
            order: 2,
            child: Text(
              AppStrings.onboardingSubtitle,
              style: AppTextStyles.body,
            ),
          ),
        ],
      ),
      action: FadeSlideIn(
        order: 3,
        child: PrimaryButton(
          label: AppStrings.onboardingCta,
          onPressed: () => context.push(AppRoutes.phoneLogin),
        ),
      ),
    );
  }
}
