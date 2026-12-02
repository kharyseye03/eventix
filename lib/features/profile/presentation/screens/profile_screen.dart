import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/constants.dart';
import '../../../../core/router/app_router.dart';
import '../../../../shared/widgets/accent_icon_box.dart';
import '../../../../shared/widgets/fade_slide_in.dart';
import '../../../auth/data/session_mock.dart';
import '../../../booking/data/bookings_mock.dart';
import '../../../events/data/favorites_mock.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  // shortcut: les écrans de compte (infos, paiement, notifications, aide) n'existent pas, à brancher dessus
  static void _notYetAvailable() {}

  @override
  Widget build(BuildContext context) {
    void logout() {
      signedInPhone = null;
      context.go(AppRoutes.onboarding);
    }

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.all(AppDimens.screenPadding),
          children: [
            const FadeSlideIn(
              child: Text(
                AppStrings.profileTitle,
                style: AppTextStyles.headline,
              ),
            ),
            const SizedBox(height: AppDimens.spaceL),
            FadeSlideIn(
              order: 1,
              child: _MemberCard(phone: signedInPhone ?? ''),
            ),
            const SizedBox(height: AppDimens.spaceM),
            const FadeSlideIn(order: 2, child: _StatsCard()),
            const SizedBox(height: AppDimens.spaceL),
            const _SectionLabel(AppStrings.myAccount),
            FadeSlideIn(
              order: 3,
              child: _SettingsGroup(
                items: [
                  const _SettingsItem(
                    icon: Icons.person_rounded,
                    color: AppColors.share,
                    label: AppStrings.personalInfo,
                    onTap: _notYetAvailable,
                  ),
                  const _SettingsItem(
                    icon: Icons.credit_card_rounded,
                    color: AppColors.share,
                    label: AppStrings.paymentMethods,
                    onTap: _notYetAvailable,
                  ),
                  _SettingsItem(
                    icon: Icons.notifications_rounded,
                    color: AppColors.accent,
                    label: AppStrings.notifications,
                    // shortcut: état affiché en dur, à relier au réglage réel des notifications
                    value: AppStrings.notificationsOn,
                    onTap: _notYetAvailable,
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppDimens.spaceL),
            const _SectionLabel(AppStrings.needHelp),
            FadeSlideIn(
              order: 4,
              child: _SettingsGroup(
                items: [
                  const _SettingsItem(
                    icon: Icons.support_agent_rounded,
                    color: AppColors.share,
                    label: AppStrings.helpSupport,
                    onTap: _notYetAvailable,
                  ),
                  _SettingsItem(
                    icon: Icons.logout_rounded,
                    color: AppColors.favorite,
                    label: AppStrings.logout,
                    onTap: logout,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MemberCard extends StatelessWidget {
  const _MemberCard({required this.phone});

  final String phone;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppDimens.spaceM),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppDimens.radiusM),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(AppStrings.memberIdentity, style: AppTextStyles.caption),
          const SizedBox(height: AppDimens.spaceS),
          Row(
            children: [
              const Text(AppStrings.senegalFlag, style: AppTextStyles.title),
              const SizedBox(width: AppDimens.spaceS),
              Expanded(child: Text(phone, style: AppTextStyles.title)),
            ],
          ),
          const SizedBox(height: AppDimens.spaceS),
          const Row(
            children: [
              AccentIconBox(
                icon: Icons.location_on_outlined,
                size: AppDimens.iconBoxSmall,
                iconSize: AppDimens.iconSizeSmall,
              ),
              SizedBox(width: AppDimens.spaceS),
              Text(AppStrings.homeLocation, style: AppTextStyles.caption),
            ],
          ),
        ],
      ),
    );
  }
}

/// Trois compteurs : favoris, billets à venir, sorties passées.
class _StatsCard extends StatelessWidget {
  const _StatsCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: AppDimens.spaceM),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppDimens.radiusM),
      ),
      // Suit les cœurs et les achats faits ailleurs dans l'app
      child: ListenableBuilder(
        listenable: Listenable.merge([favoriteEventIds, bookings]),
        builder: (context, _) {
          final upcoming = bookings.value.where((b) => b.isUpcoming).length;
          final past = bookings.value.length - upcoming;
          return IntrinsicHeight(
            child: Row(
              children: [
                _stat(
                  favoriteEventIds.value.length,
                  AppStrings.statFavorites,
                  true,
                ),
                const VerticalDivider(color: AppColors.divider),
                _stat(upcoming, AppStrings.statUpcoming(upcoming), true),
                const VerticalDivider(color: AppColors.divider),
                _stat(past, AppStrings.statPast, false),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _stat(int value, String label, bool highlighted) => Expanded(
    child: Column(
      children: [
        Text(
          '$value',
          style: AppTextStyles.title.copyWith(
            color: highlighted ? AppColors.primary : AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: AppDimens.spaceXs),
        Text(label, style: AppTextStyles.caption, textAlign: TextAlign.center),
      ],
    ),
  );
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppDimens.spaceS),
      child: Text(
        text,
        style: AppTextStyles.eyebrow.copyWith(color: AppColors.textSecondary),
      ),
    );
  }
}

class _SettingsItem {
  const _SettingsItem({
    required this.icon,
    required this.color,
    required this.label,
    required this.onTap,
    this.value,
  });

  final IconData icon;
  final Color color;
  final String label;
  final VoidCallback onTap;

  /// Texte jaune avant la flèche (« Activées »).
  final String? value;
}

/// Bloc de lignes séparées par un filet.
class _SettingsGroup extends StatelessWidget {
  const _SettingsGroup({required this.items});

  final List<_SettingsItem> items;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(AppDimens.radiusM),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          for (final (i, item) in items.indexed) ...[
            if (i > 0)
              const Divider(
                height: AppDimens.borderWidth,
                color: AppColors.divider,
                indent: AppDimens.spaceM,
                endIndent: AppDimens.spaceM,
              ),
            InkWell(
              onTap: item.onTap,
              child: Padding(
                padding: const EdgeInsets.all(AppDimens.spaceM),
                child: Row(
                  children: [
                    AccentIconBox(icon: item.icon, color: item.color),
                    const SizedBox(width: AppDimens.spaceM),
                    Expanded(
                      child: Text(item.label, style: AppTextStyles.label),
                    ),
                    if (item.value != null) ...[
                      Text(item.value!, style: AppTextStyles.link),
                      const SizedBox(width: AppDimens.spaceS),
                    ],
                    const AccentIconBox(
                      icon: Icons.chevron_right_rounded,
                      size: AppDimens.iconBoxSmall,
                      iconSize: AppDimens.iconSizeSmall,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
