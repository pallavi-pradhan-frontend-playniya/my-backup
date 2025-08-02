import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../routes/route_names.dart';
import '../core/services/wallet_service.dart';
import '../core/services/model/wallet.dart';

class BalanceCard extends StatefulWidget {
  final double? walletBalance;
  final Function(double)? onBalanceUpdate;

  const BalanceCard({super.key, this.walletBalance, this.onBalanceUpdate});

  @override
  State<BalanceCard> createState() => _BalanceCardState();
}

class _BalanceCardState extends State<BalanceCard> {
  double currentBalance = 0.0;
  bool isLoadingBalance = false;

  @override
  void initState() {
    super.initState();
    if (widget.walletBalance != null) {
      currentBalance = widget.walletBalance!;
    } else {
      _fetchWalletBalance();
    }
  }

  @override
  void didUpdateWidget(BalanceCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.walletBalance != null && widget.walletBalance != oldWidget.walletBalance) {
      setState(() {
        currentBalance = widget.walletBalance!;
      });
    }
  }

  Future<void> _fetchWalletBalance() async {
    setState(() {
      isLoadingBalance = true;
    });

    try {
      final userId = await WalletService.getUserId();
      if (userId != null && userId.trim().isNotEmpty) {
        final walletData = await WalletService.fetchWallet();
        if (walletData != null) {
          final data = walletData.data;
          final totalBalance = (data?.depositedAmount ?? 0) +
              (data?.bonusAmount ?? 0) +
              (data?.initialbonusAmount ?? 0) +
              (data?.withdrawAmount ?? 0);

          setState(() {
            currentBalance = totalBalance.toDouble();
            isLoadingBalance = false;
          });

          // Call the callback to update parent widget
          if (widget.onBalanceUpdate != null) {
            widget.onBalanceUpdate!(currentBalance);
          }
        } else {
          setState(() {
            isLoadingBalance = false;
          });
        }
      } else {
        setState(() {
          isLoadingBalance = false;
        });
      }
    } catch (e) {
      setState(() {
        isLoadingBalance = false;
      });
      print('Error fetching wallet balance in BalanceCard: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          GestureDetector(
            onTap: () {
              Navigator.pushNamed(context, RouteNames.WalletScreens);
            },
            child: Container(
              width: 291,
              height: 61,
              decoration: BoxDecoration(
                color: const Color(0xFF191927),
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.25),
                    offset: const Offset(0, 4),
                    blurRadius: 9.4,
                  ),
                ],
              ),
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  const Icon(Icons.account_balance_wallet, color: Colors.white),
                  const SizedBox(width: 12),
                  Text(
                    "My_Balance".tr(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Spacer(),
                  isLoadingBalance
                      ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  )
                      : Text(
                    "₹${currentBalance.toStringAsFixed(1)}",
                    style: const TextStyle(color: Colors.white),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            width: 163,
            height: 34,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF30294F),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: EdgeInsets.zero,
              ),
              onPressed: () {
                Navigator.pushNamed(context, RouteNames.addPayment);
              },
              child: Text(
                "Add_Cash".tr(),
                style: const TextStyle(fontSize: 14),
              ),
            ),
          ),
        ],
      ),
    );
  }
}