// language_selection_screen.dart
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:math';
import '../../../../theme/background_image_effect.dart';
import '../../../auth/presentation/cubit/language_selection_cubit.dart';
import '../widgets/language_button.dart';

class LanguageSelectionScreen extends StatelessWidget {
  final List<Map<String, List<Color>>> languages = const [
    {
      'English': [Color(0xFF30294F), Color(0xFF38556F), Color(0xFF418996)],
    },
    {
      'हिन्दी': [Color(0xFF30294F), Color(0xFF38556F), Color(0xFF418996)],
    },
  ];

  @override
  Widget build(BuildContext context) {
    final screen = MediaQuery.of(context).size;

    return BlocProvider(
      create: (_) => LanguageSelectionCubit(),
      child: Scaffold(
        backgroundColor: const Color(0xFF1D1322),
        body: Stack(
          children: [
            const BackgroundImageEffect(),
            SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: screen.width * 0.08),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(height: screen.height * 0.19),
                    Text(
                      'Choose_Language'.tr(),
                      style: TextStyle(
                        color: Colors.white,
                        fontFamily: 'Mulish',
                        fontSize: screen.width * 0.065,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: screen.height * 0.14),
                    Expanded(
                      child: BlocBuilder<LanguageSelectionCubit, String?>(
                        builder: (context, selectedLang) {
                          return ListView.builder(
                            itemCount: languages.length,
                            itemBuilder: (context, index) {
                              final lang = languages[index].keys.first;
                              final colors = languages[index][lang]!;
                              final isSelected = lang == selectedLang;

                              return Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 8.0,
                                ),
                                child: LanguageButton(
                                  language: lang,
                                  colors: colors,
                                  isSelected: isSelected,
                                  onTap:
                                      () => context
                                          .read<LanguageSelectionCubit>()
                                          .selectLanguage(lang),
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ),
                    SizedBox(height: screen.height * 0.02),
                    BlocBuilder<LanguageSelectionCubit, String?>(
                      builder: (context, selectedLang) {
                        return SizedBox(
                          width: screen.width * 0.5,
                          height: screen.height * 0.07,
                          child: ElevatedButton(
                            onPressed:
                                selectedLang == null
                                    ? null
                                    : () async {
                                      final prefs =
                                          await SharedPreferences.getInstance();
                                      final localeCode =
                                          selectedLang == 'English'
                                              ? 'en'
                                              : 'hi';
                                      final savedLang =
                                          selectedLang == 'हिन्दी'
                                              ? 'Hindi'
                                              : selectedLang;
                                      await prefs.setString(
                                        'selected_language',
                                        savedLang,
                                      );
                                      await context.setLocale(
                                        Locale(localeCode),
                                      );
                                      Navigator.pushNamed(context, '/carousel');
                                    },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF418996),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(60),
                              ),
                            ),
                            child: Text(
                              'Continue',
                              style: const TextStyle(
                                color: Colors.white,
                                fontFamily: 'Poppins',
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                    SizedBox(height: screen.height * 0.07),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
