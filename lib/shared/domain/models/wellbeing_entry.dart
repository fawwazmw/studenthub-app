import 'package:freezed_annotation/freezed_annotation.dart';

part 'wellbeing_entry.freezed.dart';
part 'wellbeing_entry.g.dart';

@freezed
class WellbeingEntry with _$WellbeingEntry {
  const factory WellbeingEntry({
    required int id,
    required int userId,
    required DateTime date,
    required int mood,
    required int energy,
    required int sleep,
    @Default([]) List<String> activities,
    String? note,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _WellbeingEntry;

  factory WellbeingEntry.fromJson(Map<String, dynamic> json) => _$WellbeingEntryFromJson(json);
}
