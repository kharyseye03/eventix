import 'package:flutter/material.dart';

import '../../../../core/constants/constants.dart';
import '../../data/models/event.dart';

/// Pastilles de filtre : « Tout » puis une par catégorie. null = « Tout ».
/// Avec [events], chaque pastille affiche son nombre et les catégories vides sont masquées.
class CategoryChips extends StatelessWidget {
  const CategoryChips({
    super.key,
    required this.selected,
    required this.onSelected,
    this.events,
  });

  final EventCategory? selected;
  final ValueChanged<EventCategory?> onSelected;
  final List<Event>? events;

  @override
  Widget build(BuildContext context) {
    final events = this.events;
    int countOf(EventCategory? c) =>
        events!.where((e) => c == null || e.category == c).length;

    final options = <EventCategory?>[
      null,
      ...EventCategory.values.where((c) => events == null || countOf(c) > 0),
    ];
    String labelOf(EventCategory? c) {
      final label = c?.label ?? AppStrings.categoryAll;
      return events == null ? label : AppStrings.withCount(label, countOf(c));
    }

    // Avec compteurs (favoris) : peu de pastilles, elles se partagent toute la largeur
    if (events != null) {
      return Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimens.screenPadding,
        ),
        child: Row(
          children: [
            for (final (i, category) in options.indexed) ...[
              if (i > 0) const SizedBox(width: AppDimens.spaceS),
              Expanded(
                child: _FilledPill(
                  label: labelOf(category),
                  selected: category == selected,
                  onTap: () => onSelected(category),
                ),
              ),
            ],
          ],
        ),
      );
    }

    return SizedBox(
      height: AppDimens.chipHeight,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimens.screenPadding,
        ),
        itemCount: options.length,
        separatorBuilder: (_, _) => const SizedBox(width: AppDimens.spaceS),
        itemBuilder: (context, index) {
          final category = options[index];
          final isSelected = category == selected;
          return ChoiceChip(
            label: Text(labelOf(category)),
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

class _FilledPill extends StatelessWidget {
  const _FilledPill({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      selected: selected,
      button: true,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: AppDurations.resolve(context, AppDurations.normal),
          height: AppDimens.chipHeight,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected ? AppColors.primary : AppColors.surface,
            borderRadius: BorderRadius.circular(AppDimens.radiusPill),
            border: Border.all(
              color: selected ? AppColors.primary : AppColors.divider,
              width: AppDimens.borderWidth,
            ),
          ),
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.label.copyWith(
              color: selected ? AppColors.onPrimary : AppColors.textPrimary,
            ),
          ),
        ),
      ),
    );
  }
}
