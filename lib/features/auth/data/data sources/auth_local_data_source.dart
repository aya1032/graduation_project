import '../../../../core/storage/secure_storage.dart';

class AuthLocalDataSource {
  AuthLocalDataSource(this._storage);

  final SecureStorage _storage;

  Future<void> saveToken(String token) => _storage.saveToken(token);

  Future<String?> getToken() => _storage.getToken();

  // Future<bool> hasToken() => _storage.hasToken();
  Future<bool> hasToken() async {
  final token = await getToken();

  print('Token exists: ${token != null}');
  print('Token is empty: ${token?.isEmpty}');

  return token != null && token.isNotEmpty;
}

  Future<void> clearToken() => _storage.clearToken();
}