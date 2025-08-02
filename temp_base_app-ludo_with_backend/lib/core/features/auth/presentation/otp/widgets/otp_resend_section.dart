// otp_resend_section.dart
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class ResendSection extends StatelessWidget {
  final VoidCallback? onResendPressed;

  const ResendSection({super.key, this.onResendPressed});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'receive_code'.tr(),
          style: TextStyle(
            color: Colors.white,
            fontSize: 9,
            fontFamily: "Poppins",
            fontWeight: FontWeight.w300,
            letterSpacing: 0.63,
          ),
        ),
        const SizedBox(width: 5),
        TextButton(
          onPressed: () {
            if (onResendPressed != null) {
              onResendPressed!();
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Resend OTP clicked!")),
              );
            }
          },
          child: Text(
            'resend_code'.tr(),
            style: TextStyle(
              color: colorScheme.primary,
              fontSize: 15,
              fontFamily: "Poppins",
              fontWeight: FontWeight.w500,
              letterSpacing: 0.63,
            ),
          ),
        ),
      ],
    );
  }
}
