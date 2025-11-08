import 'dart:io';
import '../../../../shared/domain/models/either.dart';
import '../../../../shared/domain/models/user.dart';
import '../../../../shared/exceptions/http_exception.dart';
import '../../domain/repositories/profile_repository.dart';
import '../datasource/profile_remote_datasource.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileRemoteDataSource remoteDataSource;

  ProfileRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<AppException, User>> getProfile() {
    return remoteDataSource.getProfile();
  }

  @override
  Future<Either<AppException, User>> updateProfile({
    String? name,
    String? avatarUrl,
  }) {
    return remoteDataSource.updateProfile(name: name, avatarUrl: avatarUrl);
  }

  @override
  Future<Either<AppException, User>> updateSettings({
    String? theme,
    bool? notificationsEnabled,
    String? language,
  }) {
    return remoteDataSource.updateSettings(
      theme: theme,
      notificationsEnabled: notificationsEnabled,
      language: language,
    );
  }

  @override
  Future<Either<AppException, User>> uploadAvatar(File imageFile) {
    return remoteDataSource.uploadAvatar(imageFile);
  }
}
