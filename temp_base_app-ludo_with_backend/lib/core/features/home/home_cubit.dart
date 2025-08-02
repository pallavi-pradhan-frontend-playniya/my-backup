import 'package:flutter_bloc/flutter_bloc.dart';

class HomeCubit extends Cubit<String> {
  HomeCubit() : super('Games');

  void selectTab(String label) {
    emit(label);
  }
}
