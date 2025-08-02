// lib/features/splash/presentation/cubit/splash_cubit.dart
import 'dart:ui';

import 'package:flutter_bloc/flutter_bloc.dart';

class SplashCubit extends Cubit<bool> {
  SplashCubit() : super(false);

    /// Starts splash screen animations with configured delays
    /// - Waits for initial delay (1 seconds)
    /// - Emits true to trigger animations
    /// - Waits for animation completion (900ms)
    /// - Calls the provided callback when complete
  void startAnimations(VoidCallback onComplete) async {
        try {
          const initialDelay = Duration(seconds: 1);
          const animationDuration = Duration(milliseconds: 100);

          await Future.delayed(initialDelay);
          emit(true);
          await Future.delayed(animationDuration);
          onComplete();
        } catch (e) {
          // Ensure the completion callback is called even if there's an error
         onComplete();
          // Consider logging the error
        }
  }
}
