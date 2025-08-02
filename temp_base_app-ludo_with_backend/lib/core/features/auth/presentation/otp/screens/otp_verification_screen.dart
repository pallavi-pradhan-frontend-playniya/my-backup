
// otp_verification_screen.dart
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../../theme/app_background_colors.dart';
import '../../../../../theme/backgroundEffectImage.dart';
import '../../cubit/otp_cubit.dart';
import '../widgets/otp_background_image.dart';
import '../widgets/otp_confirm_button.dart';
import '../widgets/otp_pin_field.dart';
import '../widgets/otp_resend_section.dart';
import '../widgets/otp_title.dart';

class OTPVerificationScreen extends StatelessWidget {
  final String? phone;
  final String? deviceId;
  final String? referral;

  const OTPVerificationScreen({
    super.key,
    this.phone,
    this.deviceId,
    this.referral,
  });

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: SharedPreferences.getInstance(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }

        final prefs = snapshot.data!;
        final storedPhone = phone ?? prefs.getString('phone');
        final storedDeviceId = deviceId ?? prefs.getString('deviceId');
        final storedReferral = referral ?? prefs.getString('referral');

        return BlocProvider(
          create: (_) {
            final cubit = OtpCubit();
            cubit.setPhoneAndDevice(
              phone: storedPhone,
              deviceId: storedDeviceId,
              referral: storedReferral,
            );
            return cubit;
          },
          child: Scaffold(
            body: Stack(
              children: [
                const BackgroundEffect(),
                const BackgroundEffectImages(),
                Center(
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const ImageWithBackground(),
                        const SizedBox(height: 20),
                        const OTPTitle(),
                        const SizedBox(height: 10),
                        Text(
                          'verification_text'.tr() + '$storedPhone',
                          style: const TextStyle(
                            color: Color(0xFFBBB0B0),
                            fontSize: 15,
                            fontFamily: "Poppins",
                            fontWeight: FontWeight.w300,
                            letterSpacing: 1.21,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 20),
                        const OTPField(),
                        const SizedBox(height: 20),
                        const ConfirmButton(),
                        const SizedBox(height: 10),
                        const ResendSection(),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}