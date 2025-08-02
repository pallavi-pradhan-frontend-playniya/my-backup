import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../../../core/theme/app_background_color.dart';
import '../../../../../../core/theme/background_effect.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../shared/widgets/common_button.dart';


class FilterScreen extends StatefulWidget {
  final ScrollController? scrollController;
  const FilterScreen({super.key, this.scrollController});

  @override
  State<FilterScreen> createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen> {
  String? selectedEntryFee;
  String? selectedDate;
  String? selectedContest;
  String? selectedPopularity;

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      setState(() {
        isLoading = false;
      });
    });
  }

  Widget buildOptionButton(
      String label,
      String? selectedValue,
      Function(String) onTap,
      ) {
    final isSelected = selectedValue == label;
    return GestureDetector(
      onTap: () => onTap(label),
      child: Container(
        margin: const EdgeInsets.only(right: 8, bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF54A0A6) : const Color(0xFF1C1B2F),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.white30),
        ),
        child: Text(
          label.tr(),
          style: const TextStyle(color: AppColors.whiteColor, fontSize: 14),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          BackgroundColor(),
          BackgroundEffect(),
          SafeArea(
            child: SingleChildScrollView(
              controller: widget.scrollController,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child:
              isLoading
                  ? buildShimmerUI()
                  : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        icon: Icon(
                          Icons.close,
                          color: AppColors.whiteColor,
                        ),
                      ),
                      Text(
                        'filter'.tr(),
                        style: const TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.w800,
                          color: AppColors.whiteColor,
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          setState(() {
                            selectedEntryFee = null;
                            selectedDate = null;
                            selectedContest = null;
                            selectedPopularity = null;
                          });
                        },
                        child: Text(
                          'clear'.tr(),
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  _buildFilterOptions(),
                  const SizedBox(height: 50),
                  Center(
                    child: Button(
                      text: "apply".tr(),
                      onPressed: () {
                        Navigator.pop(context); // Close bottom sheet
                      },
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterOptions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'entry_fee'.tr(),
          style: const TextStyle(
            color: AppColors.whiteColor,
            fontWeight: FontWeight.w500,
            fontSize: 20,
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          children: [
            buildOptionButton(
              "free",
              selectedEntryFee,
                  (val) => setState(() => selectedEntryFee = val),
            ),
            buildOptionButton(
              "one_to_fifty",
              selectedEntryFee,
                  (val) => setState(() => selectedEntryFee = val),
            ),
            buildOptionButton(
              "fifty_one_to_hundred",
              selectedEntryFee,
                  (val) => setState(() => selectedEntryFee = val),
            ),
            buildOptionButton(
              "hundred_one_to_thousand",
              selectedEntryFee,
                  (val) => setState(() => selectedEntryFee = val),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Text(
          'date_added'.tr(),
          style: const TextStyle(
            color: AppColors.whiteColor,
            fontWeight: FontWeight.w500,
            fontSize: 20,
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          children: [
            buildOptionButton(
              "newest_oldest",
              selectedDate,
                  (val) => setState(() => selectedDate = val),
            ),
            buildOptionButton(
              "oldest_newest",
              selectedDate,
                  (val) => setState(() => selectedDate = val),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Text(
          'contest'.tr(),
          style: const TextStyle(
            color: AppColors.whiteColor,
            fontWeight: FontWeight.w500,
            fontSize: 20,
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          children: [
            buildOptionButton(
              "single_entry",
              selectedContest,
                  (val) => setState(() => selectedContest = val),
            ),
            buildOptionButton(
              "multi_player",
              selectedContest,
                  (val) => setState(() => selectedContest = val),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Text(
          'popularity'.tr(),
          style: const TextStyle(
            color: AppColors.whiteColor,
            fontWeight: FontWeight.w500,
            fontSize: 20,
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          children: [
            buildOptionButton(
              "high_low",
              selectedPopularity,
                  (val) => setState(() => selectedPopularity = val),
            ),
            buildOptionButton(
              "low_high",
              selectedPopularity,
                  (val) => setState(() => selectedPopularity = val),
            ),
          ],
        ),
      ],
    );
  }

  Widget buildShimmerUI() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: List.generate(5, (index) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Shimmer.fromColors(
            baseColor: Colors.grey[800]!,
            highlightColor: Colors.grey[500]!,
            child: Container(
              height: 20,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey[800],
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
        );
      }),
    );
  }
}