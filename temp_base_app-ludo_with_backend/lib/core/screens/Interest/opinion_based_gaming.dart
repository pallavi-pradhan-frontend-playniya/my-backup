import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class OpinionBasedGaming extends StatelessWidget {
  const OpinionBasedGaming({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
                     width: MediaQuery.of(context).size.width * 0.75,
                    height: MediaQuery.of(context).size.height * 0.2,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(17.1),
            border: Border.all(color: Theme.of(context).primaryColor, width: 0.9),
            gradient: LinearGradient(
              colors: [Theme.of(context).colorScheme.secondary, Theme.of(context).colorScheme.background],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.25),
                blurRadius: 3.6,
                spreadRadius: 0,
                offset: Offset(0, 3.6),
              ),
            ],
          ),
          child: Stack(
            children: [
              // Enlarged Image
              Positioned(
                left: 200, // Adjusted for better placement
                top: 0,
                child: Image.asset(
                  'assets/Images/Ellipse_75.png',
                  width: 100, // Increased width
                  height: 100, // Increased height
                ),
              ),
              // First Image
              Positioned(
                top: 18,
                child: Opacity(
                  opacity: 0.56,
                  child: Image.asset(
                    'assets/Images/opinion_removebg_preview.png',
                    width: 71.1,
                    height: 150,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              // Second Image (Controller)
              Positioned(
                left: 55,
                top: 1,
                child: Image.asset(
                  'assets/Images/opinion_removebg_preview.png',
                  width: 68,
                  height: 174,
                ),
              ),

              // Text
              Positioned(
                right: 10,
                bottom: 0,
                child: Text(
                  'opinin_based'.tr(),
                  textAlign: TextAlign.right,
                  style: GoogleFonts.signika(
                    color: Colors.white,
                    fontSize: 31.5,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.26,
                    shadows: [
                      Shadow(
                        color: Colors.black.withOpacity(0.78),
                        blurRadius: 3.6,
                        offset: Offset(1.8, 2.7),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}