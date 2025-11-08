import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../shared/domain/models/note.dart';

part 'notes_state.freezed.dart';

@freezed
class NotesState with _$NotesState {
  const factory NotesState({
    @Default([]) List<Note> notes,
    @Default(false) bool isLoading,
    String? error,
  }) = _NotesState;
}
