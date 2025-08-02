
// login_button.dart
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../../routes/route_names.dart';
import '../../cubit/login_cubit.dart';

class LoginButton extends StatelessWidget {
  final bool isCheckboxChecked;
  final VoidCallback onCheckboxError;

  const LoginButton({
    super.key,
    required this.isCheckboxChecked,
    required this.onCheckboxError,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return BlocConsumer<LoginCubit, LoginState>(
      listener: (context, state) {
        if (state is LoginSuccess) {
          Navigator.pushReplacementNamed(context, RouteNames.otp);
        } else if (state is LoginFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.error)),
          );
        }
      },
      builder: (context, state) {
        return SizedBox(
          width: screenWidth * 0.75,
          height: screenHeight * 0.06,
          child: ElevatedButton(
            onPressed: () {
              if (!isCheckboxChecked) {
                onCheckboxError();
              } else {
                context.read<LoginCubit>().sendOtp();
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF418996),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(screenWidth * 0.025),
              ),
            ),
            child: state is LoginLoading
                ? const CircularProgressIndicator(color: Colors.white)
                : Text(
              'continue'.tr(),
              style: TextStyle(fontSize: screenWidth * 0.04, color: Colors.white),
            ),
          ),
        );
      },
    );
  }
}