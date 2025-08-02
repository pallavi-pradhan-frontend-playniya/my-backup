import 'package:get_it/get_it.dart';

import '../../gamings/gaming/presentation/bloc/fantasy_league_cubit.dart';
import '../../gamings/gaming/presentation/bloc/interest_selection_cubit.dart';

final locator = GetIt.instance;

void setupLocator() {
  // Register cubits
  locator.registerFactory(() => FantasyLeagueCubit());
  locator.registerFactory(() => InterestSelectionCubit());

  // Register services

  // Register repositories
}
