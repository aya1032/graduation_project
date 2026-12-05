import 'package:aman_graduation_broject/core/network/api_endpoints.dart';
import 'package:aman_graduation_broject/features/setting/data/models/change_password_request_model.dart';
import 'package:aman_graduation_broject/features/setting/data/models/update_profile_request_model.dart';
import 'package:dio/dio.dart';


class SettingsRemoteDataSource {
  SettingsRemoteDataSource(this._dio);

  final Dio _dio;

  /// PATCH /api/user/change-password
  Future<void> changePassword(ChangePasswordRequestModel request) async {
    await _dio.patch(ApiEndpoints.changePassword, data: request.toJson());
  }


  /// PATCH /api/user/profile
Future<void> updateProfile(UpdateProfileRequestModel request) async {
  await _dio.patch(ApiEndpoints.userProfile, data: request.toJson());
}
}