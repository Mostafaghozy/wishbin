import 'dart:async';

import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:wishbin/core/constants/app_colors.dart';
import 'package:wishbin/shared/custom_text.dart';

class ResendOtpWidget extends StatefulWidget {
  final VoidCallback? onResend;

  const ResendOtpWidget({super.key, this.onResend});

  @override
  State<ResendOtpWidget> createState() => _ResendOtpWidgetState();
}

class _ResendOtpWidgetState extends State<ResendOtpWidget> {
  int remainingSeconds = 120;
  Timer? timer;

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  void startTimer() {
    timer?.cancel();

    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (remainingSeconds > 0) {
        setState(() {
          remainingSeconds--;
        });
      } else {
        timer.cancel();
      }
    });
  }

  String get formattedTime {
    final minutes = remainingSeconds ~/ 60;
    final seconds = remainingSeconds % 60;

    return '$minutes:${seconds.toString().padLeft(2, '0')}';
  }

  void resendOtp() {
    setState(() {
      remainingSeconds = 120;
    });

    startTimer();
    widget.onResend?.call();
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Countdown Timer
        CustomText(
          text: 'Remaining $formattedTime',
          size: 14,
          color: Colors.black,
        ),

        const Spacer(),

        // Resend OTP Button
        TextButton(
          onPressed: resendOtp,
          style: TextButton.styleFrom(
            padding: EdgeInsets.zero,
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          child: const CustomText(
            text: 'Resend OTP',
            size: 14,
            color: AppColors.primary,
          ),
        ),
      ],
    );
  }
}
