import 'dart:async';

import 'package:flutter/material.dart';

import '../../../../core/constants/constants.dart';

/// « Code non reçu ? » avec un compte à rebours, puis un lien pour renvoyer le code.
class ResendCountdown extends StatefulWidget {
  const ResendCountdown({super.key, required this.onResend});

  final VoidCallback onResend;

  @override
  State<ResendCountdown> createState() => _ResendCountdownState();
}

class _ResendCountdownState extends State<ResendCountdown> {
  Timer? _timer;
  int _secondsLeft = 0;

  @override
  void initState() {
    super.initState();
    _start();
  }

  void _start() {
    _secondsLeft = AppDurations.otpResend.inSeconds;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() => _secondsLeft--);
      if (_secondsLeft == 0) timer.cancel();
    });
  }

  void _resend() {
    widget.onResend();
    setState(_start);
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final minutes = (_secondsLeft ~/ 60).toString().padLeft(2, '0');
    final seconds = (_secondsLeft % 60).toString().padLeft(2, '0');

    return Column(
      children: [
        const Text(AppStrings.otpNotReceived, style: AppTextStyles.caption),
        const SizedBox(height: AppDimens.spaceXs),
        if (_secondsLeft > 0)
          Text(
            AppStrings.otpResendIn('$minutes:$seconds'),
            style: AppTextStyles.caption,
          )
        else
          TextButton(
            onPressed: _resend,
            child: Text(
              AppStrings.otpResend,
              style: AppTextStyles.caption.copyWith(color: AppColors.primary),
            ),
          ),
      ],
    );
  }
}
