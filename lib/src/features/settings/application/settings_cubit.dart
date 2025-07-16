import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:soulee/src/features/settings/components/profile_picture_privacy_selector.dart';
import 'package:soulee/src/features/settings/domain/interface/i_settings_repository.dart';
import 'dart:developer';

part 'settings_state.dart';
part 'settings_cubit.freezed.dart';

class SettingsCubit extends Cubit<SettingsState> {
  final ISettingsRepository _repo;

  SettingsCubit(this._repo) : super(const SettingsState.initial());

  Future<void> loadPrivacy() async {
    emit(const SettingsState.loading());
    try {
      final privacy = await _repo.getCurrentPrivacy();
      emit(SettingsState.success(privacy));
    } catch (e) {
      log('Load privacy failed: $e');
      emit(const SettingsState.error('Failed to load privacy'));
    }
  }

  Future<void> updatePrivacy(ProfilePicturePrivacy privacy) async {
    emit(const SettingsState.loading());
    try {
      await _repo.updateProfilePrivacy(privacy);
      emit(SettingsState.success(privacy));
    } catch (e) {
      log('Update privacy failed: $e');
      emit(const SettingsState.error('Failed to update privacy'));
    }
  }
}
