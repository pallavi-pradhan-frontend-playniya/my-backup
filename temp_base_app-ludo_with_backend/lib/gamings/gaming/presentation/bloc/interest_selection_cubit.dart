import 'package:flutter_bloc/flutter_bloc.dart';

/// Manages the selection state for game interests (maximum 5 selections)
class InterestSelectionCubit extends Cubit<Set<int>> {
  InterestSelectionCubit() : super({});

  void toggleGameSelection(int index) {
    final current = Set<int>.from(state);

    if (current.contains(index)) {
      current.remove(index);
    } else {
      if (current.length >= 5) return;
      current.add(index);
    }

    emit(current);
  }

  void clearSelection() {
    emit({});
  }

  bool isMaxSelected() => state.length >= 5;
}
