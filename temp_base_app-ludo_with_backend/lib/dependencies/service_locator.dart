import 'package:get_it/get_it.dart';
import '../core/features/auth/presentation/cubit/splash_cubit.dart';

final getIt = GetIt.instance;


/// Initializes all feature dependencies. Call once during app startup.
void initServiceLocator() {
    _registerSplashDependencies();
    _registerAuthDependencies();
    // TODO: _registerOtherFeatureDependencies();
  }

/// Registers Splash feature dependencies.
void _registerSplashDependencies() {
    getIt.registerLazySingleton<SplashCubit>(() => SplashCubit());
  }

/// Registers Auth feature dependencies.
void _registerAuthDependencies() {
    // e.g. getIt.registerLazySingleton<AuthService>(() => AuthService());
  }

/// Clears all registrations. Useful for testing.
void resetServiceLocator() => getIt.reset();
