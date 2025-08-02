import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:easy_localization/easy_localization.dart';

import '../../../../../theme/app_colors.dart';
import '../../cubit/how_it_works_cubit.dart';


class FaqItem extends StatelessWidget {
  final int index;
  const FaqItem({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    final cubit = context.watch<HowItWorksCubit>();
    final isExpanded = cubit.state[index];
    final titles = [
      'how_to_refer'.tr(),
      'how_to_refer'.tr(),
      'how_to_refer'.tr(),
      'how_to_refer'.tr(),
    ];

    return Column(
      children: [
        Container(
          margin: const EdgeInsets.only(bottom: 12),
          decoration: BoxDecoration(
            color: const Color(0xFF2C2C3A),
            borderRadius: BorderRadius.circular(8),
          ),
          child: ListTile(
            title: Text(titles[index],
                style: const TextStyle(
                  color: AppColors.whiteColor,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                )),
            trailing: Icon(
              isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
              color: AppColors.whiteColor,
            ),
            onTap: () => context.read<HowItWorksCubit>().toggleItem(index),
          ),
        ),
        if (isExpanded)
          Center(
            child: Container(
              padding: const EdgeInsets.all(12),
              width: MediaQuery.of(context).size.width / 1.4,
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: const Color(0xFF1E2736),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                children: [
                  Text('refer_share'.tr(),
                      style: const TextStyle(
                        color: AppColors.whiteColor,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      )),
                  const SizedBox(height: 4),
                  Text('refer_share'.tr(),
                      style: const TextStyle(
                        color: AppColors.whiteColor,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      )),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
