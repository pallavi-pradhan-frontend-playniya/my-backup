
// otp_confirm_button.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../../../routes/route_names.dart';
import '../../../../../../shared/widgets/custom_button.dart';
import '../../cubit/otp_cubit.dart';
import '../../../../../services/otp_verification_service.dart';

class ConfirmButton extends StatelessWidget {
  const ConfirmButton({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OtpCubit>();
    final state = context.watch<OtpCubit>().state;
    final bool isValidOtp = state.length == 4 && RegExp(r'^\d{4}$').hasMatch(state);

    return CustomButton(
      label: 'confirm'.tr(),
      onPressed: () async {
        if (!isValidOtp) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Please enter a valid 4‑digit OTP")),
          );
          return;
        }

        final success = await OtpVerificationService.verifyOtpAndStore(
          context: context,
          phone: cubit.phone,
          code: state,
          deviceId: cubit.deviceId,
          referral: cubit.referral,
        );

        if (!success) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("OTP verification failed. Please try again.")),
          );
          return;
        }

        /* 🔸 नया लॉजिक: userRegistered पढ़ो और रूट चुनो */
        final prefs = await SharedPreferences.getInstance();
        final isRegistered = prefs.getBool('userRegisterede') ?? false;

        if (isRegistered) {
          Navigator.pushReplacementNamed(context, RouteNames.homepage);
        } else {
          Navigator.pushReplacementNamed(context, RouteNames.gamingChallenges);
        }
      },
    );

  }
}