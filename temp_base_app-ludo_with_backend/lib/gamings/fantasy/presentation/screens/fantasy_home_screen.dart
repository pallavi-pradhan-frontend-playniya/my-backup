import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class FantasyPage extends StatelessWidget {
  const FantasyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        'fantasy_page'.tr(),
        style: const TextStyle(color: Colors.green, fontSize: 29),
      ),
    );
  }
}