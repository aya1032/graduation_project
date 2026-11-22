import 'package:aman_graduation_broject/features/auth/cubit/forgetpassword/forgetpassword_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/repositories/auth_repository.dart';


class ForgotPasswordCubit extends Cubit<ForgotPasswordState> {
  ForgotPasswordCubit(this._repository)
      : super(const ForgotPasswordInitial());

  final AuthRepository _repository;

  Future<void> sendResetLink(String email) async {
    emit(const ForgotPasswordLoading());

    final result = await _repository.forgotPassword(email.trim());

    if (isClosed) return;

    result.fold(
      (failure) => emit(ForgotPasswordError(failure.message)),
      (_) => emit(const ForgotPasswordSent()),
    );
  }
}