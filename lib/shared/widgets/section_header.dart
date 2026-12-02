import 'package:flutter/material.dart';

import '../../core/constants/constants.dart';

/// Titre de section avec un lien à droite (« Tout voir »).
class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.title,
    required this.actionLabel,
    required this.onAction,
  });

  final String title;
  final String actionLabel;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Text(title, style: AppTextStyles.title)),
        TextButton(
          onPressed: onAction,
          child: Text(actionLabel, style: AppTextStyles.link),
        ),
      ],
    );
  }
}
