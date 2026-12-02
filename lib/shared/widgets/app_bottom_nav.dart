import 'package:flutter/material.dart';

import '../../core/constants/constants.dart';

/// Barre de navigation du bas : l'onglet actif a une pastille jaune.
class AppBottomNav extends StatelessWidget {
  const AppBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  static const _items = [
    (Icons.home_rounded, AppStrings.tabHome),
    (Icons.favorite_rounded, AppStrings.tabFavorites),
    (Icons.confirmation_number_rounded, AppStrings.tabTickets),
    (Icons.person_rounded, AppStrings.tabProfile),
  ];

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.navBar,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: AppDimens.spaceS),
          child: Row(
            children: [
              for (var i = 0; i < _items.length; i++)
                Expanded(
                  child: _NavItem(
                    icon: _items[i].$1,
                    label: _items[i].$2,
                    selected: i == currentIndex,
                    onTap: () => onTap(i),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppColors.primary : AppColors.textSecondary;

    return Semantics(
      selected: selected,
      button: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppDimens.radiusM),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedContainer(
              duration: AppDurations.resolve(context, AppDurations.normal),
              width: AppDimens.navPillWidth,
              height: AppDimens.navPillHeight,
              decoration: BoxDecoration(
                color: selected ? AppColors.primary : Colors.transparent,
                borderRadius: BorderRadius.circular(AppDimens.radiusPill),
              ),
              child: Icon(
                icon,
                size: AppDimens.iconSize,
                color: selected ? AppColors.onPrimary : AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: AppDimens.spaceXs),
            Text(label, style: AppTextStyles.navLabel.copyWith(color: color)),
          ],
        ),
      ),
    );
  }
}
