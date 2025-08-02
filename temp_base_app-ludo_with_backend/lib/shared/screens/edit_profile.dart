import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../../core/theme/app_background_color.dart';

class ProfileEditScreen extends StatefulWidget {
  final String email;
  final String phone;
  final String dob;
  final String gender;
  final String state;

  const ProfileEditScreen({
    super.key,
    required this.email,
    required this.phone,
    required this.dob,
    required this.gender,
    required this.state,
  });

  @override
  State<ProfileEditScreen> createState() => _ProfileEditScreenState();
}

class _ProfileEditScreenState extends State<ProfileEditScreen> {
  late TextEditingController _dobController;
  late TextEditingController _emailController;
  late TextEditingController _phoneController;
  late TextEditingController _genderController;
  late TextEditingController _stateController;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController(text: widget.email);
    _phoneController = TextEditingController(text: widget.phone);
    _dobController = TextEditingController(text: widget.dob);
    _genderController = TextEditingController(text: widget.gender);
    _stateController = TextEditingController(text: widget.state);
  }

  @override
  void dispose() {
    _dobController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _genderController.dispose();
    _stateController.dispose();
    super.dispose();
  }

  void _pickDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2000, 1, 1),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
    final formatter = DateFormat('dd/MM/yyyy');
    String formattedDate = formatter.format(picked);
      setState(() {
        _dobController.text = formattedDate;
      });
    }
  }

  void _saveChanges() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('email', _emailController.text);
    await prefs.setString('phone', _phoneController.text);
    await prefs.setString('dob', _dobController.text);
    await prefs.setString('gender', _genderController.text);
    await prefs.setString('state', _stateController.text);

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text("profile_saved".tr())));

    Navigator.pop(context, {
      'email': _emailController.text,
      'phone': _phoneController.text,
      'dob': _dobController.text,
      'gender': _genderController.text,
      'state': _stateController.text,
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Stack(
        children: [
          BackgroundColor(),
          SingleChildScrollView(
            child: Column(
              children: [
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      width: double.infinity,
                      height: screenHeight / 5,
                      decoration: BoxDecoration(
                        color: const Color.fromRGBO(65, 137, 150, 0.20),
                        borderRadius: const BorderRadius.only(
                          bottomLeft: Radius.circular(80),
                          bottomRight: Radius.circular(80),
                        ),
                      ),
                      child: Center(
                        child: RichText(
                          text: TextSpan(
                            style: const TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 15.884,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 1.588,
                              height: 11.913 / 15.884,
                            ),
                            children: const [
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
                            border: Border.all(color: Colors.white, width: 2),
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
                    border: Border.all(color: Colors.white, width: 1),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    "name_placeholder".tr(),
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 17,
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(height: 30),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  child: Column(
                    children: [
                      buildInputField(
                        label: "email".tr(),
                        controller: _emailController,
                      ),
                      const SizedBox(height: 10),
                      buildInputField(
                        label: "phone".tr(),
                        controller: _phoneController,
                      ),
                      const SizedBox(height: 10),
                      buildDateInputField(),
                      const SizedBox(height: 10),
                      buildInputField(
                        label: "gender".tr(),
                        controller: _genderController,
                      ),
                      const SizedBox(height: 10),
                      buildInputField(
                        label: "state".tr(),
                        isDropdown: true,
                        controller: _stateController,
                      ),
                      const SizedBox(height: 20),
                      SizedBox(
                        width: MediaQuery.of(context).size.width / 1.5,
                        height: 45,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.teal.shade700,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          onPressed: _saveChanges,
                          child: Text(
                            "save_changes".tr(),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildInputField({
    required String label,
    IconData? suffixIcon,
    bool isDropdown = false,
    TextEditingController? controller,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 5),
        TextField(
          controller: controller,
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            suffixIcon: suffixIcon != null
                ? Icon(suffixIcon, color: Colors.white70)
                : isDropdown
                ? const Icon(Icons.arrow_drop_down, color: Colors.white70)
                : null,
            enabledBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: Colors.white70),
              borderRadius: BorderRadius.circular(10),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: Colors.teal),
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
      ],
    );
  }

  Widget buildDateInputField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "dob".tr(),
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 5),
        GestureDetector(
          onTap: _pickDate,
          child: AbsorbPointer(
            child: TextField(
              controller: _dobController,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: "DD/MM/YYYY",
                hintStyle: const TextStyle(color: Colors.white70),
                suffixIcon: const Icon(
                  Icons.calendar_today,
                  color: Colors.white70,
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: Colors.white70),
                  borderRadius: BorderRadius.circular(10),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: Colors.teal),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
