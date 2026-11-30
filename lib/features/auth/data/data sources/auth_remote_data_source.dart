import 'package:aman_graduation_broject/features/auth/data/model/login_request_model.dart';
import 'package:aman_graduation_broject/features/auth/data/model/register_request_model.dart';
import 'package:aman_graduation_broject/features/auth/data/model/reset_password_request_model.dart';
import 'package:aman_graduation_broject/features/auth/data/model/user_model.dart';
import 'package:aman_graduation_broject/features/auth/data/model/varify_reset_code_request_model.dart';
import 'package:dio/dio.dart';

import '../../../../core/network/api_endpoints.dart';


class AuthRemoteDataSource {
  AuthRemoteDataSource(this._dio);

  final Dio _dio;

  /// POST /api/auth/login  →  بيرجّع التوكن
  Future<String> login(LoginRequestModel request) async {
    final response = await _dio.post(
      ApiEndpoints.login,
      data: request.toJson(),
    );

    return response.data['data']['token'] as String;
  }

  /// POST /api/auth/register  →  بيرجّع بيانات المستخدم
  Future<UserModel> register(RegisterRequestModel request) async {
    final response = await _dio.post(
      ApiEndpoints.register,
      data: request.toJson(),
    );

    return UserModel.fromJson(
      response.data['data']['userData'] as Map<String, dynamic>,
    );
  }

  /// POST /api/auth/forgot-password  →  يبعت كود 6 أرقام للإيميل
  /// الرد دايماً 200 (حتى لو الإيميل مش مسجل)، و data: null
  Future<void> forgotPassword(String email) async {
    await _dio.post(
      ApiEndpoints.forgotPassword,
      data: {'email': email},
    );
  }

  /// POST /api/auth/verify-reset-code  →  يتحقق من الكود
  /// 400 لو الكود غلط أو منتهي
  Future<void> verifyResetCode(VerifyResetCodeRequestModel request) async {
    await _dio.post(
      ApiEndpoints.verifyResetCode,
      data: request.toJson(),
    );
  }

  /// POST /api/auth/reset-password  →  يغيّر كلمة المرور
  Future<void> resetPassword(ResetPasswordRequestModel request) async {
    await _dio.post(
      ApiEndpoints.resetPassword,
      data: request.toJson(),
    );
  }
}