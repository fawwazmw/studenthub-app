import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../shared/domain/models/wellbeing_entry.dart';

part 'wellbeing_state.freezed.dart';

@freezed
class WellbeingState with _$WellbeingState {
  const factory WellbeingState({
    @Default([]) List<WellbeingEntry> entries,
    @Default(false) bool isLoading,
    String? error,
    Map<String, dynamic>? stats,
  }) = _WellbeingState;
}
