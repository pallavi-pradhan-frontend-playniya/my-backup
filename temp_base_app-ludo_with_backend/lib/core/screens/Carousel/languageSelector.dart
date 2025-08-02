// language_selector.dart
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LanguageSelector extends StatefulWidget {
  @override
  _LanguageSelectorState createState() => _LanguageSelectorState();
}

class _LanguageSelectorState extends State<LanguageSelector> {
  String selectedLanguage = 'English';
  String englishLogo = 'assets/images/english_logo.png';
  String hindiLogo = 'assets/images/hindi_logo.png';

  final Map<String, Locale> localeMap = {
    'English': const Locale('en'),
    'Hindi': const Locale('hi'),
  };

  @override
  void initState() {
    super.initState();
    _loadLanguage();
  }

  Future<void> _loadLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    final lang = prefs.getString('selected_language');
    if (lang != null && localeMap.containsKey(lang)) {
      setState(() {
        selectedLanguage = lang;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 143,
      height: 34,
      decoration: BoxDecoration(
        color: const Color(0xFF181C2B),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Stack(
        alignment: Alignment.centerLeft,
        children: [
          Positioned(
            right: 1,
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: selectedLanguage,
                dropdownColor: const Color(0xFF181C2B),
                icon: Image.asset(
                  'assets/images/Chevron Down.png',
                  width: 13,
                  height: 10,
                ),
                onChanged: (String? newValue) async {
                  if (newValue != null) {
                    setState(() {
                      selectedLanguage = newValue;
                    });
                    if (localeMap.containsKey(newValue)) {
                      final prefs = await SharedPreferences.getInstance();
                      await prefs.setString('selected_language', newValue);
                      await context.setLocale(localeMap[newValue]!);
                    }
                  }
                },
                items: [
                  {'label': 'English', 'value': 'English'},
                  {'label': 'हिन्दी', 'value': 'Hindi'}
                ].map((langMap) {
                  return DropdownMenuItem(
                    value: langMap['value'],
                    child: Row(
                      children: [
                        Transform.rotate(
                          angle: 2.643 * (pi / 180),
                          child: Image.asset(
                            langMap['value'] == 'English' ? englishLogo : hindiLogo,
                            width: 18,
                            height: 18,
                            fit: BoxFit.contain,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          langMap['label']!,
                          style: const TextStyle(color: Colors.white),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
