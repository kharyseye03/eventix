import 'package:flutter/material.dart';

import '../../core/constants/constants.dart';
import 'app_back_button.dart';

/// Écran affiché pour un lien vers un contenu qui n'existe pas (ou plus).
class NotFoundScreen extends StatelessWidget {
  const NotFoundScreen({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.all(AppDimens.spaceM),
              child: AppBackButton(),
            ),
            Expanded(
              child: Center(child: Text(message, style: AppTextStyles.body)),
            ),
          ],
        ),
      ),
    );
  }
}
