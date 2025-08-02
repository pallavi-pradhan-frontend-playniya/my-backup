import 'package:flutter_bloc/flutter_bloc.dart';

/// Manages the state for fantasy league category selection
/// Allows toggling between a selected category and no selection
class FantasyLeagueCubit extends Cubit<String?> {
  FantasyLeagueCubit() : super(null);

    /// Toggles the selection state for a category
    /// If the category is already selected, it will be deselected
    /// Otherwise, it will be selected
  void toggleCategory(String category) {
    emit(state == category ? null : category);
  }
}
