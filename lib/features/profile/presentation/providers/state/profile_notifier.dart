import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../shared/mixins/exception_handler_mixin.dart';
import '../../../domain/providers/profile_providers.dart';
import 'profile_state.dart';

final profileNotifierProvider = StateNotifierProvider<ProfileNotifier, ProfileState>((ref) {
  final repository = ref.watch(profileRepositoryProvider);
  return ProfileNotifier(repository);
});

class ProfileNotifier extends StateNotifier<ProfileState> with ExceptionHandlerMixin {
  final dynamic _repository;

  ProfileNotifier(this._repository) : super(const ProfileState());

  Future<void> loadProfile() async {
    state = state.copyWith(isLoading: true, error: null);

    final result = await _repository.getProfile();

    result.fold(
      (error) {
        state = state.copyWith(
          isLoading: false,
          error: error.message,
        );
      },
      (user) {
        state = state.copyWith(
          isLoading: false,
          user: user,
          error: null,
        );
      },
    );
  }

  Future<bool> updateProfile({
    String? name,
    String? avatarUrl,
  }) async {
    state = state.copyWith(error: null);

    final result = await _repository.updateProfile(
      name: name,
      avatarUrl: avatarUrl,
    );

    return result.fold(
      (error) {
        state = state.copyWith(error: error.message);
        return false;
      },
      (user) {
        state = state.copyWith(
          user: user,
          error: null,
        );
        return true;
      },
    );
  }

  Future<bool> uploadAvatar(File imageFile) async {
    state = state.copyWith(isUploading: true, error: null);

    final result = await _repository.uploadAvatar(imageFile);

    return result.fold(
      (error) {
        state = state.copyWith(
          isUploading: false,
          error: error.message,
        );
        return false;
      },
      (user) {
        state = state.copyWith(
          isUploading: false,
          user: user,
          error: null,
        );
        return true;
      },
    );
  }

  Future<bool> updateSettings({
    String? theme,
    bool? notificationsEnabled,
    String? language,
  }) async {
    state = state.copyWith(error: null);

    final result = await _repository.updateSettings(
      theme: theme,
      notificationsEnabled: notificationsEnabled,
      language: language,
    );

    return result.fold(
      (error) {
        state = state.copyWith(error: error.message);
        return false;
      },
      (user) {
        state = state.copyWith(
          user: user,
          error: null,
        );
        return true;
      },
    );
  }
}
