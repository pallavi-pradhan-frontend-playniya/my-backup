// language_selection_cubit.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LanguageSelectionCubit extends Cubit<String?> {
  LanguageSelectionCubit() : super(null) {
    _loadSelectedLanguage();
  }

  void selectLanguage(String language) async {
    emit(language);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('selected_language', language);
  }

  Future<void> _loadSelectedLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    final lang = prefs.getString('selected_language');
    if (lang != null) emit(lang);
  }
}
