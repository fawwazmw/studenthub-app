import '../../../../shared/domain/models/either.dart';
import '../../../../shared/domain/models/note.dart';
import '../../../../shared/exceptions/http_exception.dart';
import '../../domain/repositories/notes_repository.dart';
import '../datasource/notes_remote_datasource.dart';

class NotesRepositoryImpl implements NotesRepository {
  final NotesRemoteDataSource remoteDataSource;

  NotesRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<AppException, List<Note>>> getAllNotes({
    String? category,
    String? search,
  }) {
    return remoteDataSource.getAllNotes(category: category, search: search);
  }

  @override
  Future<Either<AppException, Note>> getNoteById(int id) {
    return remoteDataSource.getNoteById(id);
  }

  @override
  Future<Either<AppException, Note>> createNote({
    required String title,
    required String content,
    required String category,
    String? fileUrl,
    bool? isHandwriting,
  }) {
    return remoteDataSource.createNote(
      title: title,
      content: content,
      category: category,
      fileUrl: fileUrl,
      isHandwriting: isHandwriting,
    );
  }

  @override
  Future<Either<AppException, Note>> updateNote({
    required int id,
    String? title,
    String? content,
    String? category,
    String? fileUrl,
  }) {
    return remoteDataSource.updateNote(
      id: id,
      title: title,
      content: content,
      category: category,
      fileUrl: fileUrl,
    );
  }

  @override
  Future<Either<AppException, void>> deleteNote(int id) {
    return remoteDataSource.deleteNote(id);
  }

  @override
  Future<Either<AppException, Note>> uploadHandwritingFile({
    required int id,
    required String filePath,
  }) {
    return remoteDataSource.uploadHandwritingFile(id: id, filePath: filePath);
  }
}
