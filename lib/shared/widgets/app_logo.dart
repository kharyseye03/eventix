import 'package:flutter/material.dart';

import '../../core/constants/constants.dart';

/// Logo Eventix (blanc et doré), pour les fonds sombres.
class AppLogo extends StatelessWidget {
  const AppLogo({super.key, this.height = AppDimens.logoHeight});

  final double height;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      AppAssets.logo,
      height: height,
      semanticLabel: AppStrings.appName,
    );
  }
}
