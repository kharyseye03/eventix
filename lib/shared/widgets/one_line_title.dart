import 'package:flutter/material.dart';

import '../../core/constants/constants.dart';

/// Titre d'écran tenu sur une seule ligne : il rétrécit un peu si l'écran est étroit.
class OneLineTitle extends StatelessWidget {
  const OneLineTitle(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: Alignment.centerLeft,
      child: Text(text, maxLines: 1, style: AppTextStyles.screenTitle),
    );
  }
}
