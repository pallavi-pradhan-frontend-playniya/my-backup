import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../shared/widgets/gaming_card.dart';
import '../../../../../shared/widgets/primary_button.dart';
import '../../../../theme/background_image_effect.dart';
import '../../../auth/presentation/cubit/gaming_options_cubit.dart';


class GamingOptionsScreen extends StatelessWidget {
  const GamingOptionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: BlocProvider(
        create: (_) => GamingOptionsCubit(),
        child: const _GamingOptionsView(),
      ),
    );
  }
}

class _GamingOptionsView extends StatelessWidget {
  const _GamingOptionsView();

  void _onContinue(BuildContext context, int selectedIndex) {
    if (selectedIndex == -1) return;

    String route;
    switch (selectedIndex) {
      case 0:
        route = '/gaming-challenges';
        break;
      case 1:
        route = '/opinion-gaming';
        break;
      case 2:
        route = '/fantasy-league';
        break;
      default:
        return;
    }
    Navigator.pushNamed(context, route);
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const BackgroundImageEffect(),
        Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'select_interest'.tr(),
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 32),
                BlocBuilder<GamingOptionsCubit, int>(
                  builder: (context, selectedIndex) {
                    return Column(
                      children: List.generate(3, (index) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 24),
                          child: GamingCard(
                            index: index,
                            isSelected: selectedIndex == index,
                            onTap: (i) => context.read<GamingOptionsCubit>().select(i),
                          ),
                        );
                      }),
                    );
                  },
                ),
                const SizedBox(height: 16),
                BlocBuilder<GamingOptionsCubit, int>(
                  builder: (context, selectedIndex) {
                    return PrimaryButton(
                      label: 'continue'.tr(),
                      onPressed: () => _onContinue(context, selectedIndex),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
