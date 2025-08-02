import 'package:flutter_bloc/flutter_bloc.dart';

class GamingOptionsCubit extends Cubit<int> {
  GamingOptionsCubit() : super(-1);

  void select(int index) => emit(index);
}
