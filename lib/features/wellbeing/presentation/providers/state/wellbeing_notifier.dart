import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../shared/mixins/exception_handler_mixin.dart';
import '../../../domain/providers/wellbeing_providers.dart';
import 'wellbeing_state.dart';

final wellbeingNotifierProvider = StateNotifierProvider<WellbeingNotifier, WellbeingState>((ref) {
  final repository = ref.watch(wellbeingRepositoryProvider);
  return WellbeingNotifier(repository);
});

class WellbeingNotifier extends StateNotifier<WellbeingState> with ExceptionHandlerMixin {
  final dynamic _repository;

  WellbeingNotifier(this._repository) : super(const WellbeingState());

  Future<void> loadEntries({DateTime? startDate, DateTime? endDate}) async {
    state = state.copyWith(isLoading: true, error: null);

    final result = await _repository.getEntries(
      startDate: startDate,
      endDate: endDate,
    );

    result.fold(
      (error) {
        state = state.copyWith(
          isLoading: false,
          error: error.message,
        );
      },
      (entries) {
        state = state.copyWith(
          isLoading: false,
          entries: entries,
          error: null,
        );
      },
    );
  }

  Future<void> loadStats({int days = 7}) async {
    final result = await _repository.getStats(days: days);

    result.fold(
      (error) {
        state = state.copyWith(error: error.message);
      },
      (stats) {
        state = state.copyWith(stats: stats);
      },
    );
  }

  Future<bool> createEntry({
    required DateTime date,
    required int mood,
    required int energy,
    required int sleep,
    List<String>? activities,
    String? note,
  }) async {
    state = state.copyWith(error: null);

    final result = await _repository.createEntry(
      date: date,
      mood: mood,
      energy: energy,
      sleep: sleep,
      activities: activities,
      note: note,
    );

    return result.fold(
      (error) {
        state = state.copyWith(error: error.message);
        return false;
      },
      (entry) {
        state = state.copyWith(
          entries: [entry, ...state.entries],
          error: null,
        );
        loadStats();
        return true;
      },
    );
  }

  Future<bool> updateEntry({
    required int id,
    int? mood,
    int? energy,
    int? sleep,
    List<String>? activities,
    String? note,
  }) async {
    state = state.copyWith(error: null);

    final result = await _repository.updateEntry(
      id: id,
      mood: mood,
      energy: energy,
      sleep: sleep,
      activities: activities,
      note: note,
    );

    return result.fold(
      (error) {
        state = state.copyWith(error: error.message);
        return false;
      },
      (updatedEntry) {
        final List<dynamic> updatedEntries = state.entries.map((e) {
          return e.id == id ? updatedEntry : e;
        }).toList();
        
        state = state.copyWith(
          entries: updatedEntries.cast(),
          error: null,
        );
        loadStats();
        return true;
      },
    );
  }
}
