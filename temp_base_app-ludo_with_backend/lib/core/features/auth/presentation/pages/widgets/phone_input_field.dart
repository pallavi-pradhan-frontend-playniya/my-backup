
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../cubit/login_cubit.dart';

class PhoneInputField extends StatefulWidget {
  const PhoneInputField({super.key});

  @override
  State<PhoneInputField> createState() => _PhoneInputFieldState();
}

class _PhoneInputFieldState extends State<PhoneInputField> {
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _inviteController = TextEditingController();
  String selectedCountryCode = '+91';
  final List<String> countryCodes = ['+91'];

  @override
  void initState() {
    super.initState();
    _loadPhoneFromPrefs();
  }

  Future<void> _loadPhoneFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final storedPhone = prefs.getString('phone');
    if (storedPhone != null && storedPhone.startsWith(selectedCountryCode)) {
      final number = storedPhone.substring(selectedCountryCode.length);
      _phoneController.text = number;
      context.read<LoginCubit>().updatePhone(storedPhone);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Phone Input UI
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.white),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              DropdownButton<String>(
                value: selectedCountryCode,
                underline: const SizedBox(),
                dropdownColor: Colors.black87,
                style: const TextStyle(color: Colors.white),
                iconEnabledColor: Colors.white,
                items: countryCodes.map((code) {
                  return DropdownMenuItem<String>(
                    value: code,
                    child: Text(code),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() => selectedCountryCode = value);
                    context.read<LoginCubit>().updatePhone(selectedCountryCode + _phoneController.text);
                  }
                },
              ),
              const Text("|", style: TextStyle(color: Colors.white70)),
              const SizedBox(width: 10),
              Expanded(
                child: TextField(
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  maxLength: 10,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  onChanged: (val) {
                    final fullPhone = selectedCountryCode + val;
                    context.read<LoginCubit>().updatePhone(fullPhone);
                  },
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    counterText: '',
                    hintText: 'enter_phone_number'.tr(),
                    hintStyle: const TextStyle(color: Colors.white54),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
