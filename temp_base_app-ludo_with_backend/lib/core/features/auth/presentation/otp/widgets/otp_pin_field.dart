
// otp_pin_field.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import '../../cubit/otp_cubit.dart';

class OTPField extends StatelessWidget {
  const OTPField({super.key});

  @override
  Widget build(BuildContext context) {
    final otpCubit = context.read<OtpCubit>();

    return SizedBox(
      width: 360,
      child: PinCodeTextField(
        appContext: context,
        length: 4,
        keyboardType: TextInputType.number,
        onChanged: otpCubit.updateOtp,
        textStyle: const TextStyle(
          color: Colors.white,
          fontSize: 22,
          fontWeight: FontWeight.bold,
        ),
        pinTheme: PinTheme(
          shape: PinCodeFieldShape.box,
          borderRadius: BorderRadius.circular(12),
          fieldHeight: 70,
          fieldWidth: 65,
          activeColor: Colors.white,
          inactiveColor: Colors.white,
          selectedColor: Colors.blueAccent,
        ),
      ),
    );
  }
}