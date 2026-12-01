import 'package:flutter/material.dart';

import '../../../../core/constants/constants.dart';
import '../../data/models/event.dart';

/// Pastilles de filtre : « Tout » puis une par catégorie. null = « Tout ».
class CategoryChips extends StatelessWidget {
  const CategoryChips({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  final EventCategory? selected;
  final ValueChanged<EventCategory?> onSelected;

  @override
  Widget build(BuildContext context) {
    final options = <EventCategory?>[null, ...EventCategory.values];

    return SizedBox(
      height: AppDimens.chipHeight,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: AppDimens.screenPadding),
        itemCount: options.length,
        separatorBuilder: (_, _) => const SizedBox(width: AppDimens.spaceS),
        itemBuilder: (context, index) {
          final category = options[index];
          final isSelected = category == selected;
          return ChoiceChip(
            label: Text(category?.label ?? AppStrings.categoryAll),
            selected: isSelected,
            onSelected: (_) => onSelected(category),
            showCheckmark: false,
            labelStyle: AppTextStyles.label.copyWith(
              color: isSelected ? AppColors.onPrimary : AppColors.textPrimary,
            ),
            backgroundColor: AppColors.surface,
            selectedColor: AppColors.primary,
            side: BorderSide.none,
            shape: const StadiumBorder(),
          );
        },
      ),
    );
  }
}
