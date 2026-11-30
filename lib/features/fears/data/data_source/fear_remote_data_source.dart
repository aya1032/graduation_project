import 'package:aman_graduation_broject/core/network/api_endpoints.dart';
import 'package:dio/dio.dart';



class FearRemoteDataSource {
  FearRemoteDataSource(this._dio);

  final Dio _dio;

  /// PATCH /api/user/fears
  /// الباك بيستبدل القائمة كلها، فبنبعت المصفوفة كاملة
  Future<void> saveSelectedFears(List<String> fears) async {
    await _dio.patch(
      ApiEndpoints.userFears,
      data: {'selectedFears': fears},
    );
  }
}