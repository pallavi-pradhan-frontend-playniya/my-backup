import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/theme/app_background_color.dart';
import '../../presentation/app_home_screen.dart';
import '../../routes/route_names.dart';
import 'edit_profile.dart';

class ProfileScreenview extends StatefulWidget {
  const ProfileScreenview({super.key});

  @override
  State<ProfileScreenview> createState() => _ProfileScreenviewState();
}

class _ProfileScreenviewState extends State<ProfileScreenview> {
  String email = "john.doe@example.com";
  String phone = "+91 9876543210";
  String dob = "01/01/2000";
  String gender = "Male";
  String state = "Maharashtra";

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Stack(
        children: [
          const BackgroundColor(),
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  color: const Color(0xFF181C2B),
                  child: Column(
                    children: [
                      Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Container(
                            width: double.infinity,
                            height: screenHeight / 5,
                            decoration: const BoxDecoration(
                              color: Color.fromRGBO(65, 137, 150, 0.20),
                              borderRadius: BorderRadius.only(
                                bottomLeft: Radius.circular(80),
                                bottomRight: Radius.circular(80),
                              ),
                            ),
                            child: Center(
                              child: RichText(
                                text: const TextSpan(
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 15.884,
                                    fontWeight: FontWeight.w900,
                                    letterSpacing: 1.588,
                                    height: 11.913 / 15.884,
                                  ),
                                  children: [
                                    TextSpan(
                                      text: "P",
                                      style: TextStyle(color: Colors.teal),
                                    ),
                                    TextSpan(
                                      text: "LAY",
                                      style: TextStyle(color: Colors.white),
                                    ),
                                    TextSpan(
                                      text: "N",
                                      style: TextStyle(color: Colors.teal),
                                    ),
                                    TextSpan(
                                      text: "IYA",
                                      style: TextStyle(color: Colors.white),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          Positioned(
                            top: 30,
                            left: 10,
                            child: IconButton(
                              icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
                              onPressed: () {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(builder: (_) => const HomePage()),
                                );
                              },
                            ),
                          ),
                          Positioned(
                            top: screenHeight / 4 - 90,
                            left: 0,
                            right: 0,
                            child: Center(
                              child: Container(
                                width: 96,
                                height: 96,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: LinearGradient(
                                    colors: [Colors.teal, Colors.teal.shade200],
                                  ),
                                  border: Border.all(
                                    color: Colors.white,
                                    width: 2,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 60),
                      Container(
                        width: 200,
                        height: 35,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(25),
                          border: Border.all(color: Colors.white, width: .8),
                        ),
                        alignment: Alignment.center,
                        child: const Text(
                          "John Doe",
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 17,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      const SizedBox(height: 5),
                      InkWell(
                        onTap: () async {
                          final updatedData = await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ProfileEditScreen(
                                email: email,
                                phone: phone,
                                dob: dob,
                                gender: gender,
                                state: state,
                              ),
                            ),
                          );

                          if (updatedData != null) {
                            setState(() {
                              email = updatedData['email'];
                              phone = updatedData['phone'];
                              dob = updatedData['dob'];
                              gender = updatedData['gender'];
                              state = updatedData['state'];
                            });
                          }
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30),
                            border: Border.all(color: Colors.white, width: 0.3),
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'Edit Profile',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 10,
                                ),
                              ),
                              SizedBox(width: 4),
                              Icon(Icons.edit, size: 12, color: Colors.white70),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 30),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 30),
                        child: Column(
                          children: [
                            buildDisplayField(label: "Email", value: email),
                            const SizedBox(height: 10),
                            buildDisplayField(label: "Phone", value: phone),
                            const SizedBox(height: 10),
                            buildDisplayField(label: "Date of Birth", value: dob),
                            const SizedBox(height: 10),
                            buildDisplayField(label: "Gender", value: gender),
                            const SizedBox(height: 10),
                            buildDisplayField(label: "State", value: state),
                            const SizedBox(height: 20),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    "More",
                    textAlign: TextAlign.start,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    vertical: 16,
                    horizontal: 16,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF181C2B),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      _buildOptionTile(Icons.favorite_border, "KYC", () {
                        print("KYC tapped");
                      }),
                      _buildOptionTile(Icons.credit_card, "Bank Accounts", () {
                        print("Bank Accounts tapped");
                      }),
                      _buildOptionTile(Icons.language, "Language", () {
                        print("Language tapped");
                      }),
                      _buildOptionTile(Icons.shield, "Personal Data", () {
                        print("Personal Data tapped");
                      }),
                      const SizedBox(height: 24),
                      SizedBox(
                        width: screenWidth / 3,
                        child: OutlinedButton(
                          onPressed: () async {
                            final prefs = await SharedPreferences.getInstance();
                            await prefs.remove('accessToken');
                              Navigator.pushNamed(context, RouteNames.login);
                          },
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Colors.redAccent),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                          ),
                          child: const Text(
                            "Logout",
                            style: TextStyle(color: Colors.redAccent),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        "Version 1.0.4",
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildDisplayField({required String label, required String value}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 5),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
          decoration: BoxDecoration(
            color: const Color(0xFF191D2C),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.white70),
          ),
          child: Text(value, style: const TextStyle(color: Colors.white)),
        ),
      ],
    );
  }

  Widget _buildOptionTile(IconData icon, String title, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: InkWell(
        onTap: onTap,
        child: Row(
          children: [
            Icon(icon, color: Colors.grey.shade400, size: 20),
            const SizedBox(width: 16),
            Text(
              title,
              style: const TextStyle(color: Colors.white, fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }
}
