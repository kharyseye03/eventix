import 'package:flutter/material.dart';

import '../../../../core/constants/constants.dart';
import '../../../../shared/formatters/price_formatter.dart';
import '../../../events/data/models/event.dart';

/// Une catégorie de billet. Sélectionnée : bordure jaune et choix de la quantité.
class TicketOptionCard extends StatelessWidget {
  const TicketOptionCard({
    super.key,
    required this.ticket,
    required this.selected,
    required this.quantity,
    required this.onSelect,
    required this.onQuantityChanged,
  });

  final TicketType ticket;
  final bool selected;
  final int quantity;
  final VoidCallback onSelect;
  final ValueChanged<int> onQuantityChanged;

  @override
  Widget build(BuildContext context) {
    final duration = AppDurations.resolve(context, AppDurations.normal);

    return Semantics(
      selected: selected,
      child: GestureDetector(
        onTap: onSelect,
        child: AnimatedContainer(
          duration: duration,
          padding: const EdgeInsets.all(AppDimens.spaceM),
          decoration: BoxDecoration(
            color: selected ? AppColors.selectedSurface : AppColors.surface,
            borderRadius: BorderRadius.circular(AppDimens.radiusM),
            border: Border.all(
              color: selected ? AppColors.primary : Colors.transparent,
              width: AppDimens.borderWidth,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    selected
                        ? Icons.radio_button_checked_rounded
                        : Icons.radio_button_unchecked_rounded,
                    color: selected
                        ? AppColors.primary
                        : AppColors.textSecondary,
                    size: AppDimens.iconSize,
                  ),
                  const SizedBox(width: AppDimens.spaceS),
                  Expanded(
                    child: Text(ticket.name, style: AppTextStyles.itemTitle),
                  ),
                  Text(
                    formatPrice(ticket.price),
                    style: selected
                        ? AppTextStyles.price
                        : AppTextStyles.price.copyWith(
                            color: AppColors.textPrimary,
                          ),
                  ),
                ],
              ),
              const SizedBox(height: AppDimens.spaceXs),
              Text(ticket.description, style: AppTextStyles.caption),
              const SizedBox(height: AppDimens.spaceS),
              // Le sélecteur de quantité apparaît en douceur sur la carte choisie
              AnimatedSize(
                duration: duration,
                alignment: Alignment.topCenter,
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        selected
                            ? AppStrings.ticketsSelected(quantity)
                            : AppStrings.ticketAvailable,
                        style: AppTextStyles.caption.copyWith(
                          color: selected
                              ? AppColors.primary
                              : AppColors.textSecondary,
                        ),
                      ),
                    ),
                    if (selected)
                      _QuantityStepper(
                        quantity: quantity,
                        onChanged: onQuantityChanged,
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _QuantityStepper extends StatelessWidget {
  const _QuantityStepper({required this.quantity, required this.onChanged});

  final int quantity;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _StepButton(
          icon: Icons.remove_rounded,
          tooltip: AppStrings.removeTicket,
          onPressed: quantity > 1 ? () => onChanged(quantity - 1) : null,
        ),
        SizedBox(
          width: AppDimens.iconBox,
          child: Text(
            '$quantity',
            textAlign: TextAlign.center,
            style: AppTextStyles.itemTitle,
          ),
        ),
        _StepButton(
          icon: Icons.add_rounded,
          tooltip: AppStrings.addTicket,
          onPressed: quantity < maxTicketsPerOrder
              ? () => onChanged(quantity + 1)
              : null,
        ),
      ],
    );
  }
}

class _StepButton extends StatelessWidget {
  const _StepButton({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return IconButton.filled(
      onPressed: onPressed,
      tooltip: tooltip,
      icon: Icon(icon, size: AppDimens.iconSize),
      style: IconButton.styleFrom(
        backgroundColor: AppColors.accent,
        foregroundColor: AppColors.textPrimary,
        disabledBackgroundColor: AppColors.accent.withValues(
          alpha: AppDimens.disabledOpacity,
        ),
        fixedSize: const Size.square(AppDimens.iconBox),
        minimumSize: const Size.square(AppDimens.iconBox),
        padding: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimens.radiusS),
        ),
      ),
    );
  }
}
