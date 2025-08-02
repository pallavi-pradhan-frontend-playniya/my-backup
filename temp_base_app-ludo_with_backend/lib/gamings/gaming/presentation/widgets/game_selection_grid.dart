import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/interest_selection_cubit.dart';
import 'game_tile.dart';

class GameSelectionGrid extends StatelessWidget {
  GameSelectionGrid({Key? key}) : super(key: key);

  final List<String> games = [
    'arcade'.tr(),
    'puzzle'.tr(),
    'trivia'.tr(),
    'board_games'.tr(),
    'quiz'.tr(),
    'racing'.tr(),
  ];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<InterestSelectionCubit, Set<int>>(
      builder: (context, selectedIndices) {
        final maxSelected =
            context.read<InterestSelectionCubit>().isMaxSelected();
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              if (maxSelected)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Text(
                    'maximum_selection_reached'.tr(),
                    style: TextStyle(
                      color: Colors.amber,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: games.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,
                  childAspectRatio: 164 / 71,
                ),
                itemBuilder: (context, index) {
                  return GameTile(
                    gameName: games[index],
                    isSelected: selectedIndices.contains(index),
                    onTap:
                        () => context
                            .read<InterestSelectionCubit>()
                            .toggleGameSelection(index),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
