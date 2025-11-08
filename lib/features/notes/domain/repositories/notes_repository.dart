import '../../../../shared/domain/models/either.dart';
import '../../../../shared/domain/models/note.dart';
import '../../../../shared/exceptions/http_exception.dart';

abstract class NotesRepository {
  Future<Either<AppException, List<Note>>> getAllNotes({
    String? category,
    String? search,
  });
  Future<Either<AppException, Note>> getNoteById(int id);
  Future<Either<AppException, Note>> createNote({
    required String title,
    required String content,
    required String category,
    String? fileUrl,
    bool? isHandwriting,
  });
  Future<Either<AppException, Note>> updateNote({
    required int id,
    String? title,
    String? content,
    String? category,
    String? fileUrl,
  });
  Future<Either<AppException, void>> deleteNote(int id);
  Future<Either<AppException, Note>> uploadHandwritingFile({
    required int id,
    required String filePath,
  });
}
