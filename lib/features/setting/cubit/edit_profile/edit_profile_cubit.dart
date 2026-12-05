import 'package:aman_graduation_broject/features/setting/data/models/update_profile_request_model.dart';
import 'package:aman_graduation_broject/features/setting/data/repository/setting_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'edit_profile_state.dart';

class EditProfileCubit extends Cubit<EditProfileState> {
  EditProfileCubit(this._repository) : super(const EditProfileInitial());

  final SettingsRepository _repository;

  Future<void> save({
    required String parentName,
    required String childName,
    required int childAge,
  }) async {
    if (state is EditProfileLoading) return;
    emit(const EditProfileLoading());

    final result = await _repository.updateProfile(
      UpdateProfileRequestModel(
        parentName: parentName.trim(),
        childName: childName.trim(),
        childAge: childAge,
      ),
    );
    if (isClosed) return;

    result.fold(
      (f) {
        final m = f.message.toLowerCase();
        emit(EditProfileError(
          m.contains('between 4 and 8')
              ? 'عمر الطفل يجب أن يكون بين 4 و 8 سنوات'
              : f.message,
        ));
      },
      (_) => emit(const EditProfileSuccess()),
    );
  }
}