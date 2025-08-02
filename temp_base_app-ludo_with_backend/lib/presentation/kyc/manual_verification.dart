import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import '../../../../../core/theme/app_background_color.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/background_effect.dart';
import '../../../../shared/widgets/common_button.dart';
import 'document_verification_failed.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(),
      home: IncorrectKYCVerification(),
    ),
  );
}

class IncorrectKYCVerification extends StatefulWidget {
  @override
  _IncorrectKYCVerificationState createState() =>
      _IncorrectKYCVerificationState();
}

class _IncorrectKYCVerificationState extends State<IncorrectKYCVerification> {
  File? _image;

  Future<void> _pickImage() async {
    final pickedFile = await ImagePicker().pickImage(
      source: ImageSource.gallery,
    );
    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Stack(
          children: [

            BackgroundColor(),
            BackgroundEffect(),

            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                  Text(
                    "manual_kyc_verification".tr(),
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w400,
                      letterSpacing: 0.96,
                      height: 1.0,
                    ),
                  ),
                  SizedBox(height: 80),

                  Text(
                    "file_rejected".tr(),
                    style: TextStyle(
                      color: Colors.red,
                      fontSize: 15.911,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w400,
                      letterSpacing: 0.636,
                      height: 1.0,
                    ),
                  ),
                  SizedBox(height: 40),

                  ElevatedButton(
                    onPressed: _pickImage,
                    style: ElevatedButton.styleFrom(
                      minimumSize: Size(269.894, 59),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      side: BorderSide(color: Colors.white),
                      backgroundColor: Color(0xFF418996),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "upload_file".tr(),
                          style: TextStyle(
                            color: AppColors.whiteColor,
                            fontSize: 20,
                          ),
                        ),
                        SizedBox(width: 8),
                        Icon(
                          Icons.file_upload_outlined,
                          size: 25,
                          color: AppColors.whiteColor,
                        ),
                      ],
                    ),
                  ),   SizedBox(height: 70),CommonButtons(text: "next".tr(), onPressed: (){
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) =>DocVerifyFailedScreen()),
                    );
                  }, borderRadius: BorderRadius.circular(10),),



                  SizedBox(height: 70),
                  Text(
                    "file_format_info".tr(),
                    style: TextStyle(
                      color: Color(0xFFD60F0F),
                      fontSize: 14,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w400,
                      letterSpacing: 0.56,
                      height: 1.0,
                    ),
                  ),
                  if (_image != null) ...[
                    SizedBox(height: 20),
                    Image.file(_image!, width: 200, height: 200),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
