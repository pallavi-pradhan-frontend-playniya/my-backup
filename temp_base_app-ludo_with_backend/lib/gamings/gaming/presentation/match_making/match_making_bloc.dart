import 'package:flutter_bloc/flutter_bloc.dart';
import 'match_event.dart';
import 'match_making_state.dart';

class MatchMakingBloc extends Bloc<MatchMakingEvent, MatchMakingState> {
  MatchMakingBloc() : super(MatchInitial()) {
    on<StartMatchMaking>((event, emit) {
      emit(MatchInProgress());
    });
  }
}
