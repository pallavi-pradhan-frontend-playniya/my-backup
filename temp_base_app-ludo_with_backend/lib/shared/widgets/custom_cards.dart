import 'package:flutter/cupertino.dart';

//CustomCard IN Carousel_1
class CustomCard extends StatelessWidget {
  final Widget child;
  CustomCard({required this.child});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Container(
          width: 148,
        height: 258,
        decoration: BoxDecoration(
          color: Color(0xFF30294F),
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Color(0xFFD6D5DD).withOpacity(0.3),
              spreadRadius: -2,
              blurRadius: 35.7,
              offset: Offset(0, 0),
            ),
          ],
        ),
        child: Center(child: child),
      ),
    );
  }
}
// //CustomCard IN Carousel_1

