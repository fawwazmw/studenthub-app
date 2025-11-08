import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../shared/domain/models/note.dart';
import '../../../../../shared/mixins/exception_handler_mixin.dart';
import '../../../domain/providers/notes_providers.dart';
import 'notes_state.dart';

final notesNotifierProvider = StateNotifierProvider<NotesNotifier, NotesState>((ref) {
  final repository = ref.watch(notesRepositoryProvider);
  return NotesNotifier(repository);
});

class NotesNotifier extends StateNotifier<NotesState> with ExceptionHandlerMixin {
  final dynamic _repository;

  NotesNotifier(this._repository) : super(const NotesState());

  Future<void> loadNotes({String? category, String? search}) async {
    state = state.copyWith(isLoading: true, error: null);

    final result = await _repository.getAllNotes(
      category: category,
      search: search,
    );

    result.fold(
      (error) {
        state = state.copyWith(
          isLoading: false,
          error: error.message,
        );
      },
      (notes) {
        state = state.copyWith(
          isLoading: false,
          notes: notes,
          error: null,
        );
      },
    );
  }

  Future<Note?> createNote({
    required String title,
    required String content,
    required String category,
    String? fileUrl,
    bool? isHandwriting,
  }) async {
    state = state.copyWith(error: null);

    final result = await _repository.createNote(
      title: title,
      content: content,
      category: category,
      fileUrl: fileUrl,
      isHandwriting: isHandwriting,
    );

    return result.fold(
      (error) {
        state = state.copyWith(error: error.message);
        return null;
      },
      (note) {
        state = state.copyWith(
          notes: [note, ...state.notes],
          error: null,
        );
        return note;
      },
    );
  }

  Future<bool> updateNote({
    required int id,
    String? title,
    String? content,
    String? category,
    String? fileUrl,
  }) async {
    state = state.copyWith(error: null);

    final result = await _repository.updateNote(
      id: id,
      title: title,
      content: content,
      category: category,
      fileUrl: fileUrl,
    );

    return result.fold(
      (error) {
        state = state.copyWith(error: error.message);
        return false;
      },
      (updatedNote) {
        final updatedNotes = List<dynamic>.from(state.notes.map((n) {
          return n.id == id ? updatedNote : n;
        }));
        state = state.copyWith(
          notes: updatedNotes.cast(),
          error: null,
        );
        return true;
      },
    );
  }

  Future<bool> deleteNote(int id) async {
    state = state.copyWith(error: null);

    final result = await _repository.deleteNote(id);

    return result.fold(
      (error) {
        state = state.copyWith(error: error.message);
        return false;
      },
      (_) {
        final updatedNotes = List<dynamic>.from(state.notes.where((n) => n.id != id));
        state = state.copyWith(
          notes: updatedNotes.cast(),
          error: null,
        );
        return true;
      },
    );
  }

  Future<Note?> uploadHandwritingFile({
    required int id,
    required String filePath,
  }) async {
    state = state.copyWith(error: null);

    final result = await _repository.uploadHandwritingFile(id: id, filePath: filePath);

    return result.fold(
      (error) {
        state = state.copyWith(error: error.message);
        return null;
      },
      (note) {
        final updatedNotes = state.notes
            .map<Note>((n) => n.id == id ? note : n)
            .toList();
        state = state.copyWith(
          notes: updatedNotes,
          error: null,
        );
        return note;
      },
    );
  }
}
