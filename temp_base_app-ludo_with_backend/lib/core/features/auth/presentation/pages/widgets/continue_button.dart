import 'package:flutter/material.dart';
import '../../otp/screens/otp_verification_screen.dart';


class ContinueButton extends StatelessWidget {
  const ContinueButton({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
      final screenWidth = MediaQuery.of(context).size.width;
      final screenHeight = MediaQuery.of(context).size.height;
    return SizedBox(
      width: screenWidth * 0.75,
      height: screenHeight * 0.06,
      child: ElevatedButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => OTPVerificationScreen(phone: '7766066310', deviceId: '7766066310',)),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Theme.of(context).primaryColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(screenWidth * 0.025),
          ),
        ),
        child: Text(
             "Continue", // Consider using a localized string
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                fontSize: screenWidth * 0.04,
                color: Colors.white,
              ),
        ),
      ),
    );
  }
}
