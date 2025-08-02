// otp_cubit.dart
import 'package:flutter_bloc/flutter_bloc.dart';

class OtpCubit extends Cubit<String> {
  OtpCubit() : super('');

  String phone = '';
  String deviceId = '';
  String? referral;

  void setPhoneAndDevice({
    required String? phone,
    required String? deviceId,
    String? referral,
  }) {
    this.phone = phone ?? '';
    this.deviceId = deviceId ?? '';
    this.referral = referral;
  }

  void updateOtp(String otp) {
    emit(otp);
  }
}
