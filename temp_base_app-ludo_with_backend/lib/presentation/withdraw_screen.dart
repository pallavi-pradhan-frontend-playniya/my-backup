import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../../core/theme/app_colors.dart';
import '../routes/route_names.dart';
import '../shared/widgets/common_button.dart';

class WithdrawScreen extends StatefulWidget {
  const WithdrawScreen({super.key});

  @override
  State<WithdrawScreen> createState() => _WithdrawScreenState();
}

class _WithdrawScreenState extends State<WithdrawScreen> {
  bool isLoading = true;
  final TextEditingController _amountController = TextEditingController();

  @override
  void initState() {
    super.initState();

    _amountController.addListener(() {
      final text = _amountController.text;
      if (text.isNotEmpty) {
        final value = int.tryParse(text) ?? 0;
        if (value > 50000) {
          _amountController.text = '50000';
          _amountController.selection = TextSelection.fromPosition(
            TextPosition(offset: _amountController.text.length),
          );
        }
      }
    });

    Future.delayed(const Duration(seconds: 2), () {
      setState(() {
        isLoading = false;
      });
    });
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeColor = const Color(0xFF2D3A60);

    return Scaffold(
      body: SafeArea(
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [AppColors.buttonColor, AppColors.background],
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: isLoading
                ? _buildShimmerContent()
                : _buildActualContent(themeColor),
          ),
        ),
      ),
    );
  }

  Widget _buildShimmerContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 40),
        _shimmerBox(height: 150),
        const SizedBox(height: 20),
        _shimmerBox(height: 50),
        const SizedBox(height: 20),
        _shimmerBox(height: 80),
        const Spacer(),
        Center(child: _shimmerBox(width: 200, height: 45)),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _shimmerBox({double width = double.infinity, required double height}) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[700]!,
      highlightColor: Colors.grey[300]!,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: Colors.grey,
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  Widget _buildActualContent(Color themeColor) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 20),
        Row(
          children: [
            IconButton(
              icon: const Icon(Icons.arrow_back_ios, color:AppColors.whiteColor),
              onPressed: () => Navigator.pop(context),
            ),
            const SizedBox(width: 10),
            Text(
              "withdraw".tr(),
              style: const TextStyle(
                fontSize: 22,
                fontFamily: 'Mulish',
                letterSpacing: 1.5,
                color: AppColors.whiteColor,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        const SizedBox(height: 40),

        // 🆕 Fixed-size withdrawal card
        Center(
          child: Container(
            width: 339,
            height: 172,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(
              color: const Color(0x38131020),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Text(
                  '₹',
                  style: TextStyle(
                    fontSize: 40,
                    color: AppColors.whiteColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    controller: _amountController,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    style: const TextStyle(
                      fontSize: 60,
                      fontWeight: FontWeight.w600,
                      color: AppColors.whiteColor,
                    ),
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      hintText: '0',
                      hintStyle: TextStyle(
                        fontSize: 60,
                        fontWeight: FontWeight.w600,
                        color: Colors.white38,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 16),
        const Center(
          child: Text(
            '₹2,657',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: AppColors.whiteColor,
            ),
          ),
        ),
        Center(
          child: Text(
            "available_balance".tr(),
            style: const TextStyle(
              fontSize: 14,
              letterSpacing: .56,
              color: Colors.white70,
            ),
          ),
        ),
        const SizedBox(height: 30),

        Text(
          'to'.tr(),
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 10),

        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: themeColor,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            children: [
              const CircleAvatar(
                backgroundColor: AppColors.whiteColor,
                radius: 20,
                child: Icon(Icons.person, color: Colors.black),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'john_doe'.tr(),
                      style: const TextStyle(
                        color: AppColors.whiteColor,
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      "personal_wallet".tr(),
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios, color: Colors.white70, size: 16),
            ],
          ),
        ),

        const SizedBox(height: 30),
        Text(
          "withdraw_guidelines".tr(),
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 10),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: themeColor,
            borderRadius: BorderRadius.circular(10),
          ),
              child: Text(
               "withdrawal_guidelines_description".tr(),
                style: const TextStyle(
                  color: AppColors.whiteColor,
                  fontSize: 14,
                  fontWeight: FontWeight.w300,
                ),
             ),
        ),
        const Spacer(),
        Center(
          child: CommonButtons(
            text: 'withdraw_rs'.tr(),
            onPressed: () {
              final enteredAmount = int.tryParse(_amountController.text);
              if (enteredAmount != null && enteredAmount > 0) {
    Navigator.pushNamed(context, RouteNames.WithdrawalSuccessfulScreen);
    // Trigger withdraw logic
    } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text("please_enter_valid_amount".tr()),
                    backgroundColor: Colors.red,
                  ),
                );
              }
            },
            borderRadius: BorderRadius.circular(5),
          ),
        ),
        const SizedBox(height: 30),
      ],
    );
  }
}
