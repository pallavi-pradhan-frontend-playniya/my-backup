import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
/// Manages the state of a carousel widget, handling automatic scrolling
/// and manual page changes.
class CarouselCubit extends Cubit<int> {
  final int totalPages;
  final Duration autoScrollDuration;
  Timer? _timer;

   /// Creates a carousel cubit with the specified number of pages.
    ///
    /// [totalPages] must be greater than 0.
    /// [autoScrollDuration] defaults to 3 seconds if not specified.
    CarouselCubit(
      this.totalPages, {
      this.autoScrollDuration = const Duration(seconds: 3),
    })  : assert(totalPages > 0, 'Total pages must be greater than 0'),
          super(0) {
    _startAutoScroll();
  }

  void _startAutoScroll() {
    _timer = Timer.periodic(autoScrollDuration, (timer) {
      final nextPage = (state + 1) % totalPages;
      emit(nextPage);
    });
  }

  void changePage(int index) => emit(index);

  /// Pauses the auto-scrolling timer.
  void pauseAutoScroll() {
      _timer?.cancel();
      _timer = null;
    }

  /// Resumes the auto-scrolling timer if it's not already active.
  void resumeAutoScroll() {
      if (_timer == null) {
       _startAutoScroll();
      }
    }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
