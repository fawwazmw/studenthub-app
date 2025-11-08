import 'dart:io';
import '../../../../shared/domain/models/either.dart';
import '../../../../shared/domain/models/user.dart';
import '../../../../shared/exceptions/http_exception.dart';

abstract class ProfileRepository {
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
