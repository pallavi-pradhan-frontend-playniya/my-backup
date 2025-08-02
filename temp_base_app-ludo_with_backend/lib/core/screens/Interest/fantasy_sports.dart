import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';


class FantasySports extends StatelessWidget {

   // Class constants for asset paths
    static const String ellipseAsset = 'assets/Images/Ellipse 75.png';
    static const String fantasyMainAsset = 'assets/Images/fantasy_sports-removebg-preview 1 (1).png';
    static const String fantasySecondaryAsset = 'assets/Images/fantasy-removebg-preview 1 (1).png';


      BoxDecoration _buildCardDecoration() {
          return BoxDecoration(
            borderRadius: BorderRadius.circular(17.1),
            border: Border.all(color: const Color(0xFF418996), width: 0.9),
            gradient: const LinearGradient(
              colors: [Color(0xFF30294F), Color(0xFF131020)],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.25),
                blurRadius: 3.6,
               spreadRadius: 0,
                offset: const Offset(0, 3.6),
              ),
            ],
          );
        }

  @override
  Widget build(BuildContext context) {
        return Center(
         child: Container(
          width: 283.5,
          height: 167.4,
           decoration: _buildCardDecoration(),
          child: Stack(
            children: [
              // Enlarged Image
              Positioned(
                left: 200, // Adjusted for better placement
                top: 0,
                child: Image.asset(
                  ellipseAsset,
                  width: 100, // Increased width
                  height: 100, // Increased height
                ),
              ),
              // First Image
              Positioned(
                left: 3,
                top: 35,
                child: Image.asset(
                  fantasyMainAsset,
                  width: 152,
                  height: 140,
                ),
              ),
              Positioned(
                top: 8,
                left: 5,
                child: Opacity(
                  opacity: 0.56,
                  child: Image.asset(
                    fantasySecondaryAsset,
                    width: 67.1,
                    height: 157,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Positioned(
                right: 10,
                bottom: 0,
                child: Text(
                  'fantasy_sport'.tr(),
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
        )
        );
  }
}