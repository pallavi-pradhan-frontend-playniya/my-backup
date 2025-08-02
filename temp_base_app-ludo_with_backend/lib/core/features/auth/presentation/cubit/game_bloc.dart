import 'package:flutter_bloc/flutter_bloc.dart';

class GameState {
  final bool isLoading;
  final bool showGreeting;

  GameState({required this.isLoading, required this.showGreeting});
}

class GameEvent {
  const GameEvent();
}

class LoadGameEvent extends GameEvent {}

class GameBloc extends Bloc<GameEvent, GameState> {
  GameBloc() : super(GameState(isLoading: true, showGreeting: true)) {
    on<LoadGameEvent>((event, emit) async {
      await Future.delayed(const Duration(seconds: 5));
      emit(GameState(isLoading: false, showGreeting: true));
      await Future.delayed(const Duration(seconds: 5));
      emit(GameState(isLoading: false, showGreeting: false));
    });
  }
}
