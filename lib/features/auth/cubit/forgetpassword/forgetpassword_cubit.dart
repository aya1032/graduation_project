import 'package:aman_graduation_broject/features/auth/cubit/forgetpassword/forgetpassword_state.dart';
import 'package:aman_graduation_broject/features/auth/data/model/reset_password_request_model.dart';
import 'package:aman_graduation_broject/features/auth/data/model/varify_reset_code_request_model.dart';
import 'package:aman_graduation_broject/features/auth/data/repositories/auth_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class ForgotPasswordCubit extends Cubit<ForgotPasswordState> {
  ForgotPasswordCubit(this._repository)
      : super(const ForgotPasswordInitial());

  final AuthRepository _repository;

  // بنحتفظ بيهم بين الشاشات
  String _email = '';
  String _resetCode = '';

  String get email => _email;

  /// الخطوة 1: إرسال الكود
  Future<void> sendCode(String email) async {
    if (state is ForgotPasswordLoading) return;
    emit(const ForgotPasswordLoading());

    _email = email.trim();
    final result = await _repository.forgotPassword(_email);
    if (isClosed) return;

    result.fold(
      (f) => emit(ForgotPasswordError(_translate(f.message))),
      (_) => emit(const ForgotPasswordCodeSent()),
    );
  }

  /// إعادة إرسال الكود (من شاشة الكود)
  Future<void> resendCode() async {
    if (state is ForgotPasswordLoading) return;
    emit(const ForgotPasswordLoading());

    final result = await _repository.forgotPassword(_email);
    if (isClosed) return;

    result.fold(
      (f) => emit(ForgotPasswordError(_translate(f.message))),
      (_) => emit(const ForgotPasswordCodeResent()),
    );
  }

  /// الخطوة 2: التحقق من الكود
  Future<void> verifyCode(String code) async {
    if (state is ForgotPasswordLoading) return;
    emit(const ForgotPasswordLoading());

    _resetCode = code.trim();
    final result = await _repository.verifyResetCode(
      VerifyResetCodeRequestModel(email: _email, resetCode: _resetCode),
    );
    if (isClosed) return;

    result.fold(
      (f) => emit(ForgotPasswordError(_translate(f.message))),
      (_) => emit(const ForgotPasswordCodeVerified()),
    );
  }

  /// الخطوة 3: كلمة المرور الجديدة
  Future<void> resetPassword({
    required String password,
    required String confirmPassword,
  }) async {
    if (state is ForgotPasswordLoading) return;
    emit(const ForgotPasswordLoading());

    final result = await _repository.resetPassword(
      ResetPasswordRequestModel(
        email: _email,
        resetCode: _resetCode,
        password: password, // من غير trim
        confirmPassword: confirmPassword,
      ),
    );
    if (isClosed) return;

    result.fold(
      (f) => emit(ForgotPasswordError(_translate(f.message))),
      (_) => emit(const ForgotPasswordSuccess()),
    );
  }

  /// ترجمة رسائل الباك الإنجليزي لعربي مفهوم للأم
  String _translate(String message) {
    final m = message.toLowerCase();
    if (m.contains('invalid or expired')) {
      return 'رمز التحقق غير صحيح أو منتهي الصلاحية';
    }
    if (m.contains('6 digits') || m.contains('numbers only')) {
      return 'رمز التحقق يجب أن يكون 6 أرقام';
    }
    if (m.contains('at least 8')) {
      return 'كلمة المرور يجب أن تكون 8 أحرف على الأقل';
    }
    if (m.contains("doesn't match")) {
      return 'كلمتا المرور غير متطابقتين';
    }
    if (m.contains('must be an email')) {
      return 'البريد الإلكتروني غير صحيح';
    }
    // رسائل عربي من الموبايل (زي NetworkFailure) أو غير معروفة
    return message;
  }
}