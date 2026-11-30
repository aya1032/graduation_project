import 'package:aman_graduation_broject/features/auth/data/model/auth_token.dart';

import '../../../../core/storage/secure_storage.dart';


class AuthLocalDataSource {
  AuthLocalDataSource(this._storage);

  final SecureStorage _storage;

  Future<void> saveTokens(AuthTokens tokens) => _storage.saveTokens(
        accessToken: tokens.accessToken,
        refreshToken: tokens.refreshToken,
      );

  Future<bool> hasSession() => _storage.hasSession();

  Future<void> clearTokens() => _storage.clearTokens();
}