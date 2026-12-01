import 'package:flutter/material.dart';

import '../../core/constants/constants.dart';

// shortcut: écran d'attente pour les onglets pas encore codés, à supprimer quand le dernier est fait
class ComingSoonScreen extends StatelessWidget {
  const ComingSoonScreen({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(title, style: AppTextStyles.title),
            const SizedBox(height: AppDimens.spaceS),
            const Text(AppStrings.comingSoon, style: AppTextStyles.body),
          ],
        ),
      ),
    );
  }
}
