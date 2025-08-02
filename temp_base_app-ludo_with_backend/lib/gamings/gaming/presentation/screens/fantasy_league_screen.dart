import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/di/service_locator.dart';
import '../../../../../core/theme/background_image_effect.dart';
import '../bloc/fantasy_league_cubit.dart';
import '../widgets/category_card.dart';
import '../widgets/subcategory_list.dart';

class FantasyLeagueScreen extends StatelessWidget {
  const FantasyLeagueScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Map<String, List<String>> categories = {
      'football'.tr(): [],
      'cricket'.tr(): ['ipl'.tr(), 'big_bash'.tr(), 't20'.tr()],
      'basketball'.tr(): [],
      'badminton'.tr(): [],
    };

    return BlocProvider(
      create: (_) => locator<FantasyLeagueCubit>(),
      child: Scaffold(
        body: Stack(
          children: [
            const BackgroundImageEffect(),
            SafeArea(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 50.0),
                  child: Center(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const SizedBox(height: 100),
                        Text(
                          'pick_fantasy_league'.tr(),
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Colors.white,
                            fontFamily: 'Mulish',
                            fontSize: 36,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.44,
                          ),
                        ),
                        const SizedBox(height: 40),
                        BlocBuilder<FantasyLeagueCubit, String?>(
                          builder: (context, selectedCategory) {
                            return Column(
                              children: categories.entries.map((entry) {
                                final category = entry.key;
                                final subItems = entry.value;
                                final isExpanded = selectedCategory == category;

                                return Column(
                                  children: [
                                    CategoryCard(
                                      category: category,
                                      isExpanded: isExpanded,
                                      onTap: () => context
                                          .read<FantasyLeagueCubit>()
                                          .toggleCategory(category),
                                    ),
                                    if (isExpanded && subItems.isNotEmpty)
                                      SubcategoryList(subItems: subItems),
                                    const SizedBox(height: 20),
                                  ],
                                );
                              }).toList(),
                            );
                          },
                        ),
                        const SizedBox(height: 40),
                        SizedBox(
                          width: 263,
                          height: 45,
                          child: ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF418996),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: Text(
                              'continue'.tr(),
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 30),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
