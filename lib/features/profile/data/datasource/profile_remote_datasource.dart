import 'dart:io';
import 'package:dio/dio.dart';
import '../../../../shared/data/remote/network_service.dart';
import '../../../../shared/domain/models/either.dart';
import '../../../../shared/domain/models/user.dart';
import '../../../../shared/exceptions/http_exception.dart';

abstract class ProfileRemoteDataSource {
  Future<Either<AppException, User>> getProfile();
  Future<Either<AppException, User>> updateProfile({
    String? name,
    String? avatarUrl,
  });
  Future<Either<AppException, User>> updateSettings({
    String? theme,
    bool? notificationsEnabled,
    String? language,
  });
  Future<Either<AppException, User>> uploadAvatar(File imageFile);
}

class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  final NetworkService networkService;
  ProfileRemoteDataSourceImpl(this.networkService);

  @override
  Future<Either<AppException, User>> getProfile() async {
    final response = await networkService.get<Map<String, dynamic>>('/profile');

    return response.fold(
      (error) => Left(error),
      (response) {
        try {
          final data = response.data?['data'] as Map<String, dynamic>;
          final user = User.fromJson(data);
          return Right(user);
        } catch (e) {
          return Left(AppException('Failed to parse profile: $e'));
        }
      },
    );
  }

  @override
  Future<Either<AppException, User>> updateProfile({
    String? name,
    String? avatarUrl,
  }) async {
    final response = await networkService.put<Map<String, dynamic>>(
      '/profile',
      data: {
        if (name != null) 'name': name,
        if (avatarUrl != null) 'avatarUrl': avatarUrl,
      },
    );

    return response.fold(
      (error) => Left(error),
      (response) {
        try {
          final data = response.data?['data'] as Map<String, dynamic>;
          final user = User.fromJson(data);
          return Right(user);
        } catch (e) {
          return Left(AppException('Failed to parse profile: $e'));
        }
      },
    );
  }

  @override
  Future<Either<AppException, User>> updateSettings({
    String? theme,
    bool? notificationsEnabled,
    String? language,
  }) async {
    final response = await networkService.put<Map<String, dynamic>>(
      '/profile/settings',
      data: {
        if (theme != null) 'theme': theme,
        if (notificationsEnabled != null) 'notificationsEnabled': notificationsEnabled,
        if (language != null) 'language': language,
      },
    );

    return response.fold(
      (error) => Left(error),
      (response) {
        try {
          final data = response.data?['data'] as Map<String, dynamic>;
          final user = User.fromJson(data);
          return Right(user);
        } catch (e) {
          return Left(AppException('Failed to parse profile: $e'));
        }
      },
    );
  }

  @override
  Future<Either<AppException, User>> uploadAvatar(File imageFile) async {
    try {
      // Create form data with the image file
      final formData = FormData.fromMap({
        'avatar': await MultipartFile.fromFile(
          imageFile.path,
          filename: imageFile.path.split('/').last,
        ),
      });

      final response = await networkService.post<Map<String, dynamic>>(
        '/profile/avatar',
        data: formData,
      );

      return response.fold(
        (error) => Left(error),
        (response) {
          try {
            final data = response.data?['data'] as Map<String, dynamic>;
            final user = User.fromJson(data);
            return Right(user);
          } catch (e) {
            return Left(AppException('Failed to parse profile: $e'));
          }
        },
      );
    } catch (e) {
      return Left(AppException('Failed to upload avatar: $e'));
    }
  }
}
