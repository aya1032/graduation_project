import 'package:aman_graduation_broject/features/setting/cubit/setting_state.dart';
import 'package:aman_graduation_broject/features/setting/data/repository/setting_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/models/change_password_request_model.dart';


class ChangePasswordCubit extends Cubit<ChangePasswordState> {
  ChangePasswordCubit(this._repository)
      : super(const ChangePasswordInitial());

  final SettingsRepository _repository;

  Future<void> submit({
    required String current,
    required String newPassword,
    required String confirm,
  }) async {
    if (state is ChangePasswordLoading) return;
    emit(const ChangePasswordLoading());

    final result = await _repository.changePassword(
      ChangePasswordRequestModel(
        currentPassword: current,
        newPassword: newPassword,
        confirmNewPassword: confirm,
      ),
    );
    if (isClosed) return;

    result.fold(
      (f) {
        final m = f.message.toLowerCase();
        if (m.contains('invalid password')) {
          emit(const ChangePasswordError(
              currentError: 'كلمة المرور الحالية غير صحيحة'));
        } else if (m.contains('different')) {
          emit(const ChangePasswordError(
              banner: 'كلمة المرور الجديدة يجب أن تختلف عن الحالية'));
        } else if (m.contains('at least 8')) {
          emit(const ChangePasswordError(
              banner: 'كلمة المرور يجب أن تكون 8 أحرف على الأقل'));
        } else if (m.contains("doesn't match")) {
          emit(const ChangePasswordError(
              banner: 'كلمتا المرور غير متطابقتين'));
        } else {
          emit(ChangePasswordError(banner: f.message));
        }
      },
      (_) => emit(const ChangePasswordSuccess()),
    );
  }
}