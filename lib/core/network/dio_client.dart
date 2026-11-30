import 'dart:async';

import 'package:dio/dio.dart';

import '../storage/secure_storage.dart';
import 'api_endpoints.dart';

class DioClient {
  DioClient(this._storage, {this.onUnauthorized}) {
    final options = BaseOptions(
      baseUrl: ApiEndpoints.baseUrl,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
      headers: {'Content-Type': 'application/json'},
    );

    dio = Dio(options);
    _refreshDio = Dio(options); // من غير Interceptors

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          if (!_isPublic(options.path)) {
            final token = await _storage.getAccessToken();
            if (token != null && token.isNotEmpty) {
              options.headers['Authorization'] = 'Bearer $token';
            }
          }
          handler.next(options);
        },
        onError: (error, handler) async {
          final request = error.requestOptions;
          final isProtected = !_isPublic(request.path);
          final alreadyRetried = request.extra['retried'] == true;

          if (error.response?.statusCode != 401 ||
              !isProtected ||
              alreadyRetried) {
            return handler.next(error);
          }

          final refreshed = await _refreshTokens();
          if (!refreshed) {
            await _storage.clearTokens();
            onUnauthorized?.call();
            return handler.next(error);
          }

          // نعيد الطلب الأصلي بالتوكن الجديد (مرة واحدة بس)
          try {
            final newToken = await _storage.getAccessToken();
            request.headers['Authorization'] = 'Bearer $newToken';
            request.extra['retried'] = true;
            final response = await dio.fetch(request);
            handler.resolve(response);
          } on DioException catch (e) {
            handler.next(e);
          }
        },
      ),
    );
  }

  final SecureStorage _storage;

  /// بتتنده لما الجلسة تخلص (نرجّع الأم للـ Login)
  final void Function()? onUnauthorized;

  late final Dio dio;
  late final Dio _refreshDio;

  // لو أكتر من طلب فشلوا مع بعض، التجديد بيحصل مرة واحدة
  Future<bool>? _refreshing;

  Future<bool> _refreshTokens() {
    return _refreshing ??= _doRefresh().whenComplete(() => _refreshing = null);
  }

  Future<bool> _doRefresh() async {
    try {
      final refreshToken = await _storage.getRefreshToken();
      if (refreshToken == null || refreshToken.isEmpty) return false;

      final response = await _refreshDio.post(
        ApiEndpoints.refreshToken,
        data: {'refreshToken': refreshToken},
      );

      final data = response.data['data'] as Map<String, dynamic>;
      await _storage.saveTokens(
        accessToken: data['accessToken'] as String,
        refreshToken: data['refreshToken'] as String, // الباك بيدوّره كل مرة
      );
      return true;
    } catch (_) {
      return false;
    }
  }

  static const _publicPaths = [
    ApiEndpoints.login,
    ApiEndpoints.register,
    ApiEndpoints.refreshToken,
    ApiEndpoints.forgotPassword,
    ApiEndpoints.verifyResetCode,
    ApiEndpoints.resetPassword,
  ];

  bool _isPublic(String path) => _publicPaths.contains(path);
}