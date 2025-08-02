import 'package:flutter_bloc/flutter_bloc.dart';

class HowItWorksCubit extends Cubit<List<bool>> {
  HowItWorksCubit() : super([false, false, false, false]);

  void toggleItem(int index) {
    final updated = [...state];
    updated[index] = !updated[index];
    emit(updated);
  }
}