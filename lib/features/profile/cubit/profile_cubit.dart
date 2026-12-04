import 'package:aman_graduation_broject/features/profile/data/repository/profile_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit(this._repository) : super(const ProfileLoading());
  final ProfileRepository _repository;

  Future<void> load() async {
    emit(const ProfileLoading());
    final result = await _repository.getProfile();
    if (isClosed) return;
    result.fold(
      (f) => emit(ProfileError(f.message)),
      (user) => emit(ProfileLoaded(user)),
    );
  }
}