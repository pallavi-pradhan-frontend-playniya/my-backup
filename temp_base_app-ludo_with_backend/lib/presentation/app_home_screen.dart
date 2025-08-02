import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // For SystemNavigator.pop
import 'package:playniya_app/presentation/referral.dart';
import 'package:playniya_app/presentation/wallets_page.dart';

import '../core/widget/custom_bottom_nav_bar.dart';
import '../core/widget/top_bar.dart';
import '../gamings/fantasy/presentation/screens/fantasy_home_screen.dart';
import '../gamings/opinion_trading/presentation/screens/opinion_home_screen.dart';
import 'app_drawer.dart';
import 'game_home_screen.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String selectedLabel = 'Games';
  double? walletBalance;

  // Method to update wallet balance from WalletScreens
  void _updateWalletBalance(double balance) {
    setState(() {
      walletBalance = balance;
    });
  }

  Widget getCurrentPage() {
    switch (selectedLabel) {
      case 'R&E':
        return const ReferAndEarnScreen();
      case 'Fantasy':
        return const FantasyPage();
      case 'Games':
        return const GameHomePage();
      case 'Opinion':
        return const OpinionPage();
      case 'Wallet':
        return WalletScreens(
          onBalanceUpdate: _updateWalletBalance, // Pass callback to WalletScreens
        );
      default:
        return const GameHomePage();
    }
  }

  bool get _isTopAndBottomBarVisible {
    return selectedLabel != 'R&E' && selectedLabel != 'Wallet';
  }

  Future<bool> _onWillPop() async {
    // Close the app directly
    SystemNavigator.pop(); // This exits the app
    return false; // Don't pop the current route
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _onWillPop,
      child: Scaffold(
        backgroundColor: const Color(0xFF151023),
        drawer: const AppDrawer(),
        body: SafeArea(
          child: Column(
            children: [
              if (_isTopAndBottomBarVisible) TopBar(walletBalance: walletBalance),
              Expanded(child: getCurrentPage()),
            ],
          ),
        ),
        bottomNavigationBar: _isTopAndBottomBarVisible
            ? CustomBottomNavBar(
          onItemSelected: (label) {
            setState(() {
              selectedLabel = label;
            });
          },
        )
            : null,
      ),
    );
  }
}