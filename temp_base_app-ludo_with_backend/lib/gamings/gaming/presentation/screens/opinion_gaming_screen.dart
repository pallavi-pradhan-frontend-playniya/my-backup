import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../../../../../core/theme/background_image_effect.dart';
import '../../../../../shared/widgets/continue_button.dart';
import '../../domain/topic.dart';
import '../bloc/opinion_gaming_cubit.dart';
import '../widgets/interest_tile.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class OpinionGamingScreen extends StatelessWidget {
  const OpinionGamingScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => OpinionGamingCubit(),
      child: const _OpinionGamingView(),
    );
  }
}

class _OpinionGamingView extends StatelessWidget {
  const _OpinionGamingView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OpinionGamingCubit>();

    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            const BackgroundImageEffect(), // 👈 Add this at the bottom layer
            SingleChildScrollView(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 38.0),
                    child: Text(
                      'pick_topics'.tr(),
                      style: const TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 50),
                  BlocBuilder<OpinionGamingCubit, List<Topic>>(
                    builder: (context, topics) {
                      return ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: topics.length,
                        itemBuilder: (context, index) {
                          final topic = topics[index];
                          return TopicTile(
                            topic: topic,
                            onTap: () => cubit.toggleTopic(index),
                          );
                        },
                      );
                    },
                  ),
                  const SizedBox(height: 20),
                  ContinueButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Page not found"),
                          backgroundColor: Colors.redAccent,
                          duration: Duration(seconds: 2),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
