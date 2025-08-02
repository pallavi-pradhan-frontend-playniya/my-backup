
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../../core/theme/app_colors.dart';

class PaymentOptionsScreen extends StatefulWidget {
  const PaymentOptionsScreen({super.key});

  @override
  State<PaymentOptionsScreen> createState() => _PaymentOptionsScreenState();
}

class _PaymentOptionsScreenState extends State<PaymentOptionsScreen> {
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    // Simulate a 5-second loading delay
    Timer(const Duration(seconds: 5), () {
      setState(() {
        _isLoading = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF418996), Color.fromRGBO(33, 32, 47, 0.21)],
          ),
        ),
        child: SafeArea(
          child: _isLoading ? _buildShimmerContent() : _buildMainContent(context),
        ),
      ),
    );
  }

  Widget _buildShimmerContent() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Shimmer.fromColors(
        baseColor: Colors.grey.shade800,
        highlightColor: Colors.grey.shade500,
        child: Column(
          children: List.generate(6, (index) {
            return Container(
              margin: const EdgeInsets.symmetric(vertical: 12),
              height: 80,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey,
                borderRadius: BorderRadius.circular(12),
              ),
            );
          }),
        ),
      ),
    );
  }

  Widget _buildMainContent(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Back Button and Title
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back_ios, color:AppColors.whiteColor),
                onPressed: () => Navigator.pop(context),
              ),
              Text(
                'payment_options'.tr(),
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.whiteColor),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Add ₹5000 Card
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(color: AppColors.background, borderRadius: BorderRadius.circular(12)),
            child: Column(
              children: [
                Text(
                  'add'.tr().toUpperCase(),
                  style: const TextStyle(color: AppColors.whiteColor, fontWeight: FontWeight.w500, fontSize: 28),
                ),
                const SizedBox(height: 4),
                Text(
                  '₹5,000',
                  style: TextStyle(color: AppColors.buttonColor, fontSize: 28, fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // Payment Offers
          Row(
            children: [
              const Icon(Icons.local_offer, color: AppColors.whiteColor),
              const SizedBox(width: 8),
              Text(
                'payment_offers'.tr(args: ['5']),
                style: const TextStyle(color: AppColors.whiteColor, fontSize: 22, fontWeight: FontWeight.w700),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              TextButton(
                onPressed: () {},
                child: Text('see_all'.tr(), style: const TextStyle(color: AppColors.whiteColor, fontSize: 11)),
              ),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: List.generate(5, (index) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 10), // spacing between containers
                      child: Container(
                        width: 222,
                        height: 54,
                        decoration: BoxDecoration(
                          color: Color(0xFF54A0A6),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Colors.white30),
                        ),
                      ),
                    );
                  }),
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          // Preferred Payment
          _preferredPaymentSection(),

          const SizedBox(height: 16),

          // Debit/Credit Card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: Colors.black, borderRadius: BorderRadius.circular(12)),
            child: Row(
              children: [
                Text('debit_credit_cards'.tr(), style: const TextStyle(color: AppColors.whiteColor)),
                const Spacer(),
                TextButton(
                  onPressed: () {
                    //Navigator.push(context, MaterialPageRoute(builder: (context) => const FilterScreen()));
                  },
                  child: Text('add'.tr(), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.buttonColor)),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Wallets Section
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: Colors.black, borderRadius: BorderRadius.circular(12)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('wallets'.tr(), style: const TextStyle(color:AppColors.whiteColor, fontSize: 16)),
                const SizedBox(height: 24),
                walletOption(name: 'Amazon Pay', amount: '₹400'),
                const Divider(color: Colors.white30),
                walletOption(name: 'wallet',amount:'Mobikwik'),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Payment Options Grid
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: Colors.black, borderRadius: BorderRadius.circular(12)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                const SizedBox(height: 30),
                Text('see_all'.tr(), style: const TextStyle(color: AppColors.whiteColor)),
                const SizedBox(height: 30),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: List.generate(4, (index) {
                    return Container(
                      width: 70,
                      height: 70,
                      decoration: BoxDecoration(
                        color: AppColors.buttonColor,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Center(
                        child: CircleAvatar(
                          backgroundColor: Colors.purple,
                          child: Text("पे", style: TextStyle(color: AppColors.buttonColor, fontWeight: FontWeight.bold, fontSize: 20)),
                        ),
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 30),
              ],
            ),
          ),

          const SizedBox(height: 32),
          _buildFooter(),
        ],
      ),
    );
  }

  Widget _preferredPaymentSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.black, borderRadius: BorderRadius.circular(12)),
      child: Row(
        children: [
          const CircleAvatar(
            backgroundColor: Colors.purple,
            child: Text("पे", style: TextStyle(color: AppColors.background, fontWeight: FontWeight.bold, fontSize: 20)),
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('UPI', style: TextStyle(color: Color(0xFF8A8A8A), fontWeight: FontWeight.w500, fontSize: 15)),
              const Text('PhonePe', style: TextStyle(color: AppColors.whiteColor, fontWeight: FontWeight.bold)),
            ],
          ),
          const Spacer(),
          InkWell(
            onTap: () {},
            child: Container(
              height: 30,
              width: 100,
              decoration: BoxDecoration(color: AppColors.buttonColor, borderRadius: BorderRadius.circular(5)),
              child: Center(
                child: Text(
                  'add_amount'.tr(args: ['₹5,000']),
                  style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: AppColors.whiteColor),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget walletOption({
    required String name,
    String? amount,
    bool selected = false,
  }) {
    return Row(
      children: [
        const CircleAvatar(
          backgroundColor: Colors.purple,
          child: Text("पे", style: TextStyle(color: AppColors.background, fontWeight: FontWeight.bold, fontSize: 20)),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(name, style: const TextStyle(color: Color(0xFF8A8A8A))),
              if (amount != null)
                Text(amount, style: const TextStyle(color: Colors.tealAccent, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
        Radio(
          value: selected,
          groupValue: true,
          onChanged: (_) {},
          fillColor: MaterialStateProperty.all(AppColors.whiteColor),
        ),
      ],
    );
  }

  Widget _buildFooter() {
    return Center(
      child: Column(
        children: [
          Row(mainAxisAlignment: MainAxisAlignment.center, children: [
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
                child: Text('PN', style: TextStyle(color: AppColors.buttonColor, fontSize: 15)),
              ),
            ),
            const SizedBox(width: 10),
            Text(
              'playniya'.tr(),
              style: const TextStyle(
                color: Color(0xFFAAA3A3),
                fontFamily: 'Mulish',
                fontSize: 30,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.2,
              ),
            ),
          ]),
          const SizedBox(height: 3),
          Text('100% Secure Transactions'.tr(), style: const TextStyle(color: Colors.white70, fontSize: 12)),
        ],
      ),
    );
  }
}