import 'dart:async';
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_background_color.dart';
import '../../../../../core/theme/background_effect.dart';
import '../core/services/model/wallet.dart';
import '../core/services/wallet_service.dart';
import '../routes/route_names.dart';
import 'app_home_screen.dart';

class WalletScreens extends StatefulWidget {
  final Function(double)? onBalanceUpdate; // Add callback parameter

  const WalletScreens({super.key, this.onBalanceUpdate});

  @override
  State<WalletScreens> createState() => _WalletScreensState();
}

class _WalletScreensState extends State<WalletScreens> {
  bool isLoading = true;
  WalletModels? walletData;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    _loadWalletData();
  }

  Future<void> _loadWalletData() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final userId = await WalletService.getUserId();
      print('User ID from SharedPreferences: $userId');

      if (userId == null || userId.trim().isEmpty) {
        print('User ID inside if condition: $userId');

        setState(() {
          errorMessage = 'User not logged in';
          isLoading = false;
        });
        return;
      }

      final data = await WalletService.fetchWallet();

      if (data != null) {
        final totalBalance = (data.data?.depositedAmount ?? 0) +
            (data.data?.bonusAmount ?? 0) +
            (data.data?.initialbonusAmount ?? 0) +
            (data.data?.withdrawAmount ?? 0);

        setState(() {
          walletData = data;
          isLoading = false;
        });

        // Call the callback to update parent widget
        if (widget.onBalanceUpdate != null) {
          widget.onBalanceUpdate!(totalBalance.toDouble());
        }
      } else {
        setState(() {
          errorMessage = 'Failed to load wallet data';
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        errorMessage = 'Error: ${e.toString()}';
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Stack(
        children: [
          const BackgroundColor(),
          const BackgroundEffect(),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(25),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  headerSection(),
                  const SizedBox(height: 20),
                  isLoading ? shimmerBox(height: 180) : balanceCard(),
                  const SizedBox(height: 20),
                  isLoading ? shimmerOffers(width) : offersSection(width),
                  const SizedBox(height: 20),
                  isLoading ? shimmerBox(height: 50) : inviteSection(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget headerSection() {
    return Row(
      children: [
        IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const HomePage()),
            );
          },
        ),
        Container(
          width: 36,
          height: 34,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF30294F), Color(0xFF418996)],
            ),
            shape: BoxShape.circle,
          ),
          child: const Center(
            child: Text(
              'PN',
              style: TextStyle(color: AppColors.buttonColor, fontSize: 15),
            ),
          ),
        ),
        const SizedBox(width: 4),
        ShaderMask(
          shaderCallback: (bounds) => const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF418996), Colors.white],
            stops: [0.355, 0.875],
          ).createShader(Rect.fromLTWH(0, 0, bounds.width, bounds.height)),
          blendMode: BlendMode.srcIn,
          child: Text(
            'wallet'.tr(),
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontSize: 27,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.54,
            ),
          ),
        ),
      ],
    );
  }

  Widget shimmerBox({required double height}) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[700]!,
      highlightColor: Colors.grey[500]!,
      child: Container(
        height: height,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.grey[700],
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }

  Widget shimmerOffers(double width) {
    return Row(
      children: List.generate(
        3,
            (_) => Expanded(
          child: Padding(
            padding: const EdgeInsets.only(right: 12),
            child: shimmerBox(height: 130),
          ),
        ),
      ),
    );
  }

  Widget balanceCard() {
    // Show error state if there's an error
    if (errorMessage != null) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(10),
        ),
      );
    }

    // Calculate total balance from API data
    final data = walletData?.data;
    final totalBalance = (data?.depositedAmount ?? 0) + (data?.bonusAmount ?? 0) +(data?.withdrawAmount ?? 0) +(data?.initialbonusAmount ?? 0);
    final bonuslBalance = (data?.bonusAmount ?? 0)+(data?.initialbonusAmount ?? 0);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          const SizedBox(height: 30),
          Text(
            "current_balance".tr(),
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 18,
              fontWeight: FontWeight.w300,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "₹$totalBalance",
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),

          // Balance breakdown section
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.05),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildBalanceItem(
                  "Deposited",
                  "₹${data?.depositedAmount ?? 0}",
                  Colors.blue,
                ),
                Container(
                  width: 1,
                  height: 30,
                  color: Colors.grey.withOpacity(0.3),
                ),
                _buildBalanceItem(
                  "Bonus",
                  "₹$bonuslBalance",
                  Colors.green,
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),
          InkWell(
            onTap: () {
              Navigator.pushNamed(context, RouteNames.addPayment);
            },
            child: Container(
              height: 35,
              width: 120,
              decoration: BoxDecoration(
                color: AppColors.buttonColor,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Text(
                  'add_cash'.tr(),
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: AppColors.whiteColor,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          TextButton(
            onPressed: () {
              Navigator.pushNamed(context, RouteNames.tranaction);
            },
            child: Text(
              "view_transaction".tr(),
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 16,
                fontWeight: FontWeight.w300,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(Icons.account_balance_wallet, color: Colors.amber),
              const SizedBox(width: 5),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "withdraw_rs".tr(),
                    style: const TextStyle(
                      color: Colors.grey,
                      fontSize: 10,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                  Text(
                    "₹${data?.withdrawAmount ?? 0}",
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              const Spacer(),
              Column(
                children: [
                  InkWell(
                    onTap: () {
                      Navigator.pushNamed(context, RouteNames.WithdrawScreen);
                    },
                    child: Container(
                      height: 35,
                      width: 100,
                      decoration: BoxDecoration(
                        color: AppColors.buttonColor,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Center(
                        child: Text(
                          'withdraw'.tr(),
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: AppColors.whiteColor,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "NOT VERIFIED YET?".tr(),
                    style: const TextStyle(
                      color: AppColors.buttonColor,
                      fontSize: 10,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }

  Widget _buildBalanceItem(String label, String amount, Color color) {
    return Column(
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Colors.grey,
            fontSize: 12,
            fontWeight: FontWeight.w400,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          amount,
          style: TextStyle(
            color: color,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget offersSection(double width) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const CircleAvatar(
              backgroundColor: Color(0xFF30294F),
              child: Text("%", style: TextStyle(color: Colors.white)),
            ),
            const SizedBox(width: 5),
            Text(
              "offers".tr(),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w700,
              ),
            ),
            const Spacer(),
            Text(
              "view_all".tr(),
              style: const TextStyle(color: Colors.white54),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              SizedBox(
                width: width / 3.7,
                height: MediaQuery.of(context).size.height * (171 / 812),
                child: offerCard("GET UPTO 60% CASH BACK", isHighlighted: true),
              ),
              SizedBox(
                width: width / 3.7,
                height: MediaQuery.of(context).size.height * (171 / 812),
                child: offerCard("GET UPTO\n40%\nCASHBACK"),
              ),
              SizedBox(
                width: width / 3.7,
                height: MediaQuery.of(context).size.height * (171 / 812),
                child: offerCard("REFER A FRIEND\nAND GET 30\nRs Cashback"),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget inviteSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "invite_and_earn".tr(),
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w700,
            fontSize: 20,
          ),
        ),
        const SizedBox(height: 10),
        Container(
          width: double.infinity,
          height: 50,
          padding: const EdgeInsets.symmetric(horizontal: 8),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: [Color(0xFF418996), Color.fromRGBO(80, 68, 134, 0.98)],
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Center(
            child: Text(
              "unlock_rewards".tr(),
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget offerCard(String text, {bool isHighlighted = false}) {
    return Container(
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isHighlighted ? const Color(0xFF54A0A6) : const Color(0xFF30294F),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.white38),
      ),
      child: Text(
        text,
        maxLines: 10,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 13,
          fontWeight: FontWeight.w400,
        ),
        textAlign: TextAlign.start,
      ),
    );
  }
}