import 'package:dio/dio.dart';
import 'package:path/path.dart' as p;

import '../../../../shared/data/remote/network_service.dart';
import '../../../../shared/domain/models/either.dart';
import '../../../../shared/domain/models/note.dart';
import '../../../../shared/exceptions/http_exception.dart';

abstract class NotesRemoteDataSource {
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

class NotesRemoteDataSourceImpl implements NotesRemoteDataSource {
  final NetworkService networkService;
  NotesRemoteDataSourceImpl(this.networkService);

  @override
  Future<Either<AppException, List<Note>>> getAllNotes({
    String? category,
    String? search,
  }) async {
    final queryParams = <String, dynamic>{};
    if (category != null) queryParams['category'] = category;
    if (search != null) queryParams['search'] = search;

    final response = await networkService.get<Map<String, dynamic>>(
      '/notes',
      queryParameters: queryParams.isEmpty ? null : queryParams,
    );

    return response.fold(
      (error) => Left(error),
      (response) {
        try {
          final data = response.data?['data'] as List<dynamic>;
          final notes = data.map((json) => Note.fromJson(json as Map<String, dynamic>)).toList();
          return Right(notes);
        } catch (e) {
          return Left(AppException('Failed to parse notes: $e'));
        }
      },
    );
  }

  @override
  Future<Either<AppException, Note>> getNoteById(int id) async {
    final response = await networkService.get<Map<String, dynamic>>('/notes/$id');

    return response.fold(
      (error) => Left(error),
      (response) {
        try {
          final data = response.data?['data'] as Map<String, dynamic>;
          final note = Note.fromJson(data);
          return Right(note);
        } catch (e) {
          return Left(AppException('Failed to parse note: $e'));
        }
      },
    );
  }

  @override
  Future<Either<AppException, Note>> createNote({
    required String title,
    required String content,
    required String category,
    String? fileUrl,
    bool? isHandwriting,
  }) async {
    final response = await networkService.post<Map<String, dynamic>>(
      '/notes',
      data: {
        'title': title,
        'content': content,
        'category': category,
        if (fileUrl != null) 'fileUrl': fileUrl,
        if (isHandwriting != null) 'isHandwriting': isHandwriting,
      },
    );

    return response.fold(
      (error) => Left(error),
      (response) {
        try {
          final data = response.data?['data'] as Map<String, dynamic>;
          final note = Note.fromJson(data);
          return Right(note);
        } catch (e) {
          return Left(AppException('Failed to parse note: $e'));
        }
      },
    );
  }

  @override
  Future<Either<AppException, Note>> updateNote({
    required int id,
    String? title,
    String? content,
    String? category,
    String? fileUrl,
  }) async {
    final response = await networkService.put<Map<String, dynamic>>(
      '/notes/$id',
      data: {
        if (title != null) 'title': title,
        if (content != null) 'content': content,
        if (category != null) 'category': category,
        if (fileUrl != null) 'fileUrl': fileUrl,
      },
    );

    return response.fold(
      (error) => Left(error),
      (response) {
        try {
          final data = response.data?['data'] as Map<String, dynamic>;
          final note = Note.fromJson(data);
          return Right(note);
        } catch (e) {
          return Left(AppException('Failed to parse note: $e'));
        }
      },
    );
  }

  @override
  Future<Either<AppException, void>> deleteNote(int id) async {
    final response = await networkService.delete<Map<String, dynamic>>('/notes/$id');

    return response.fold(
      (error) => Left(error),
      (response) => const Right(null),
    );
  }

  @override
  Future<Either<AppException, Note>> uploadHandwritingFile({
    required int id,
    required String filePath,
  }) async {
    final fileName = p.basename(filePath);
    final formData = FormData.fromMap({
      'file': await MultipartFile.fromFile(
        filePath,
        filename: fileName,
      ),
    });

    final response = await networkService.post<Map<String, dynamic>>(
      '/notes/$id/file',
      data: formData,
      options: Options(contentType: 'multipart/form-data'),
    );

    return response.fold(
      (error) => Left(error),
      (response) {
        try {
          final data = response.data?['data'] as Map<String, dynamic>;
          final note = Note.fromJson(data);
          return Right(note);
        } catch (e) {
          return Left(AppException('Failed to parse note: $e'));
        }
      },
    );
  }
}
