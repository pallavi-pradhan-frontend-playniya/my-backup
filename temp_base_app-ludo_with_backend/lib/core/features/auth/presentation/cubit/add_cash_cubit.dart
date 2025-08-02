import 'package:flutter_bloc/flutter_bloc.dart';

class AddCashState {
  final bool isLoading;

  AddCashState({required this.isLoading});
}

class AddCashCubit extends Cubit<AddCashState> {
  AddCashCubit() : super(AddCashState(isLoading: true));

  void load() {
    Future.delayed(Duration(seconds: 3), () {
      emit(AddCashState(isLoading: false));
    });
  }
}