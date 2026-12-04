import 'package:aman_graduation_broject/core/network/api_endpoints.dart';
import 'package:aman_graduation_broject/features/auth/data/model/user_model.dart';
import 'package:dio/dio.dart';


class ProfileRemoteDataSource {
  ProfileRemoteDataSource(this._dio);

  final Dio _dio;

  /// GET /api/user/profile  →  قائمة الأخواف المختارة
  Future<List<String>> getSelectedFears() async {
    final response = await _dio.get(ApiEndpoints.userProfile);
    final user = response.data['data']['user'] as Map<String, dynamic>;
    final fears = user['selectedFears'] as List<dynamic>? ?? [];
    return fears.map((e) => e.toString()).toList();
  }


  /// GET /api/user/profile  →  بيانات الأم والطفل
Future<UserModel> getProfile() async {
  final response = await _dio.get(ApiEndpoints.userProfile);
  return UserModel.fromJson(
    response.data['data']['user'] as Map<String, dynamic>,
  );
}
}