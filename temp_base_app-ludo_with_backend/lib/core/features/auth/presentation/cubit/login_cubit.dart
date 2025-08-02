
// login_cubit.dart
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../services/auth_service.dart';

class LoginCubit extends Cubit<LoginState> {
  final LoginRepository repository;
  LoginCubit(this.repository) : super(LoginInitial());

  String phone = '';
  String referral = '';

  void updatePhone(String value) {
    phone = value;
  }

  void updateInviteCode(String code) {
    referral = code;
  }

  Future<void> sendOtp() async {
    emit(LoginLoading());

    try {
      final result = await repository.sendOtp(phone);

      if (result.success) {
        final deviceInfo = DeviceInfoPlugin();
        final androidInfo = await deviceInfo.androidInfo;
        final deviceId = androidInfo.id ?? 'unknown_device';

        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('phone', phone);
        await prefs.setString('code', ''); // No code field in new model
        await prefs.setString('deviceId', deviceId);
        await prefs.setString('fcmToken', 'demo_fcm_token');
        await prefs.setBool('userRegistered', result.data.userRegistered);

        //[user ka Intrest seve karne ke liye store keya gya hai
        await prefs.setBool('userRegisterede', result.data.userRegistered);
        //ye top line]
        if (referral.isNotEmpty) {
          await prefs.setString('referral', referral);
        }

        emit(LoginSuccess(message: result.message));
      } else {
        emit(LoginFailure(error: result.message));
      }
    } catch (e) {
      emit(LoginFailure(error: e.toString()));
    }
  }
}

abstract class LoginState {}

class LoginInitial extends LoginState {}

class LoginLoading extends LoginState {}

class LoginSuccess extends LoginState {
  final String message;
  LoginSuccess({required this.message});
}

class LoginFailure extends LoginState {
  final String error;
  LoginFailure({required this.error});
}