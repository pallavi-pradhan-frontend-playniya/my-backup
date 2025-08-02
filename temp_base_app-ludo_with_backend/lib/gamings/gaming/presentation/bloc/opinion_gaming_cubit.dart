import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/topic.dart';

class OpinionGamingCubit extends Cubit<List<Topic>> {
  OpinionGamingCubit()
      : super([
    Topic(title: 'politics'.tr()),
    Topic(title: 'religion'.tr()),
    Topic(title: 'sports'.tr()),
    Topic(title: 'entertainment'.tr()),
    Topic(title: 'stocks'.tr()),
    Topic(title: 'general_knowledge'.tr()),
    Topic(title: 'technology'.tr()),
  ]);

  void toggleTopic(int index) {
    if (index < 0 || index >= state.length) return;
    final newList = List<Topic>.from(state);
    final current = newList[index];
    newList[index] = current.copyWith(isSelected: !current.isSelected);
    emit(newList);
  }
}
