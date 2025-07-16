import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:soulee/src/features/auth/domain/models/user.dart';
import 'package:soulee/src/features/auth/domain/interface/i_auth_repository.dart';
import 'package:soulee/src/features/settings/components/profile_picture_privacy_selector.dart';
import 'package:soulee/src/features/settings/domain/interface/i_settings_repository.dart';

part 'settings_state.dart';
part 'settings_cubit.freezed.dart';

class SettingsCubit extends Cubit<SettingsState> {
  final ISettingsRepository _settingsRepo;
  final IAuthRepository _authRepo;

  SettingsCubit(this._settingsRepo, this._authRepo) : super(const SettingsState.initial());

  Future<void> loadPrivacy() async {
    emit(const SettingsState.loading());
    try {
      final user = await _authRepo.getCurrentUserData();
      if (user == null) {
        emit(const SettingsState.error('User not found.'));
        return;
      }

      if (user.userType != UserType.individual) {
        // Privacy settings only apply to individual users
        emit(SettingsState.success(ProfilePicturePrivacy.public, user.userType));
        return;
      }

      final privacy = await _settingsRepo.getCurrentPrivacy();
      emit(SettingsState.success(privacy, user.userType));
    } catch (e, st) {
      log('Failed to load privacy: $e', stackTrace: st);
      emit(const SettingsState.error('Failed to load privacy settings.'));
    }
  }

  Future<void> updatePrivacy(ProfilePicturePrivacy privacy) async {
    emit(const SettingsState.loading());
    try {
      final user = await _authRepo.getCurrentUserData();
      if (user == null) {
        emit(const SettingsState.error('User not found.'));
        return;
      }

      if (user.userType != UserType.individual) {
        emit(const SettingsState.error('Only individual users can update privacy settings.'));
        return;
      }

      await _settingsRepo.updateProfilePrivacy(privacy);
      emit(SettingsState.success(privacy, user.userType));
    } catch (e, st) {
      log('Failed to update privacy: $e', stackTrace: st);
      emit(const SettingsState.error('Failed to update privacy.'));
    }
  }
}
