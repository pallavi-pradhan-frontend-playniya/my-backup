import 'package:flutter/material.dart';
import '../../routes/route_names.dart';
import '../services/wallet_service.dart';

class TopBar extends StatefulWidget {
  final double? walletBalance;

  const TopBar({super.key, this.walletBalance});

  @override
  State<TopBar> createState() => _TopBarState();
}

class _TopBarState extends State<TopBar> {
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
  void didUpdateWidget(TopBar oldWidget) {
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
      print('Error fetching wallet balance: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: () => Scaffold.of(context).openDrawer(),
            child: Center(
              child: Row(
                children: [
                  // RK Avatar with menu lines below
                  Container(
                    width: 36,
                    height: 34,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Color(0xFF30294F),
                          Color(0xFF418996),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        const Text(
                          'RK',
                          style: TextStyle(fontSize: 10, color: Colors.white),
                        ),
                        Positioned(
                          bottom: 2,
                          right: 2,
                          child: Column(
                            children: [
                              _buildMenuLine(),
                              const SizedBox(height: 2),
                              _buildMenuLine(),
                              const SizedBox(height: 2),
                              _buildMenuLine(),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 9),
                  RichText(
                    text: const TextSpan(
                      style: TextStyle(
                        fontFamily: 'Signika',
                        fontSize: 20.4,
                        fontWeight: FontWeight.w700,
                        height: 1.0,
                      ),
                      children: [
                        TextSpan(
                          text: 'P',
                          style: TextStyle(
                            color: Color(0xFF418996),
                            letterSpacing: 0.528,
                          ),
                        ),
                        TextSpan(
                          text: 'LAY',
                          style: TextStyle(
                            color: Colors.white,
                            letterSpacing: 1.32,
                          ),
                        ),
                        TextSpan(
                          text: 'N',
                          style: TextStyle(
                            color: Color(0xFF418996),
                            letterSpacing: 0.528,
                          ),
                        ),
                        TextSpan(
                          text: 'IYA',
                          style: TextStyle(
                            color: Colors.white,
                            letterSpacing: 1.32,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Row(
            children: [
              GestureDetector(
                onTap: () {
                  Navigator.pushNamed(context, RouteNames.NotificationScreen);
                },
                child: const Icon(Icons.notifications_none, color: Colors.white),
              ),
              const SizedBox(width: 16),
              GestureDetector(
                onTap: () {
                  Navigator.pushNamed(context, RouteNames.WalletScreens);
                },
                child: Row(
                  children: [
                    const Icon(Icons.account_balance_wallet_outlined, color: Colors.white),
                    const SizedBox(width: 4),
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
                        style: const TextStyle(color: Colors.white)
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildMenuLine() {
    return Container(
      width: 10,
      height: 2,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.8),
        borderRadius: BorderRadius.circular(2),
      ),
    );
  }
}