import 'package:aman_graduation_broject/features/auth/data/model/login_request_model.dart';
import 'package:aman_graduation_broject/features/auth/data/model/register_request_model.dart';
import 'package:aman_graduation_broject/features/auth/data/model/reset_password_request_model.dart';
import 'package:aman_graduation_broject/features/auth/data/model/user_model.dart';
import 'package:aman_graduation_broject/features/auth/data/model/varify_reset_code_request_model.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';


abstract class AuthRepository {
  Future<Either<Failure, Unit>> login(LoginRequestModel request);

  Future<Either<Failure, UserModel>> register(RegisterRequestModel request);

  /// الخطوة 1: إرسال كود 6 أرقام للإيميل
  Future<Either<Failure, Unit>> forgotPassword(String email);

  /// الخطوة 2: التحقق من الكود
  Future<Either<Failure, Unit>> verifyResetCode(
      VerifyResetCodeRequestModel request);

  /// الخطوة 3: تغيير كلمة المرور
  Future<Either<Failure, Unit>> resetPassword(
      ResetPasswordRequestModel request);
}