import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class OpinionPage extends StatelessWidget {
  const OpinionPage({super.key});

  @override
  Widget build(BuildContext context) {
        return Scaffold(
          backgroundColor: AppColors.background,
          body: SafeArea(
            child: Center(
              child: Text(
                'opinion_page'.tr(),
                style: TextStyle(color: Colors.green, fontSize: 29),
             ),
            ),
          ),
        );
  }
}