import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:playniya_app/core/theme/app_background_color.dart'; // Import BackgroundColor
import '../../../../core/theme/app_colors.dart';



class ChatScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          BackgroundColor(),
          ChatBackground(),
          Positioned(child: WarningDialog()),
        ],
      ),
    );
  }
}

class ChatBackground extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Container(
          decoration: BoxDecoration(
            color: Colors.white12,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(50),
              topRight: Radius.circular(50),
            ),
          ),
          margin: EdgeInsets.only(top: constraints.maxHeight * 0.08),
          child: Padding(
            padding: EdgeInsets.all(constraints.maxWidth * 0.05),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    height: constraints.maxHeight * 0.01,
                    width: constraints.maxWidth * 0.3,
                    decoration: BoxDecoration(
                      color:  Colors.white54,
                      borderRadius: BorderRadius.circular(40),
                    ),
                  ),
                  SizedBox(height: constraints.maxHeight * 0.03),
                  Container(
                    height: constraints.maxHeight * 0.07,
                    width: constraints.maxWidth * 0.9,
                    decoration: BoxDecoration(
                      color:  Colors.white12,
                      borderRadius: BorderRadius.circular(40),
                    ),
                    child: Center(child: Text("your_playniya_assistant".tr(),style: TextStyle(color:AppColors.whiteColor),)),
                  ),
                  SizedBox(height: constraints.maxHeight * 0.2),
                  ChatBubble(text: "connect_you_to".tr(), alignRight: false),
                  SizedBox(height: constraints.maxHeight * 0.05),
                  ChatBubble(text: "connect_me_fast".tr(), alignRight: true),
                  SizedBox(height: constraints.maxHeight * 0.1),
                  ChatBubble(text: "connect_you_to".tr(), alignRight: false),
                  ChatBubble(text: "connect_me_fast".tr(), alignRight: true),
                  ChatBubble(text: "  . . .  ", alignRight: false,),
                  SizedBox(height: constraints.maxHeight * 0.03),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: constraints.maxWidth * 0.02),
                    child: TextField(
                      decoration: InputDecoration(
                        prefixIcon: Icon(Icons.add_circle_outline_outlined, size: constraints.maxWidth * 0.07),
                        hintText: "type_hint".tr(),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(40),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class ChatBubble extends StatelessWidget {
  final String text;
  final bool alignRight;

  ChatBubble({required this.text, required this.alignRight});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: alignRight ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: alignRight == false ? AppColors.whiteColor : Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
            bottomLeft: alignRight ? Radius.circular(20) : Radius.zero,
            bottomRight: alignRight ? Radius.zero : Radius.circular(20),
          ),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: alignRight == false ? AppColors.background : AppColors.whiteColor,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}

class WarningDialog extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: MediaQuery.of(context).size.width * 0.8,
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.warning_amber_rounded, size: 74, color: Colors.red),
            SizedBox(height: 10),
            Text(
              "warning_title".tr(),
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.w300,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 15),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                foregroundColor: Colors.red,
                backgroundColor: Colors.white,
                side: BorderSide(color: Colors.red),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              onPressed: () {},
              child: Text(
                "read_guidelines".tr(),
                style: TextStyle(
                  color: Colors.red,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
