import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Stores the backend session in Android Keystore-backed secure storage.
/// Always read from storage (no in-memory cache).
class TokenManager {
  TokenManager({FlutterSecureStorage? storage}) : _storage = storage ?? const FlutterSecureStorage();

  final FlutterSecureStorage _storage;

  static const _accessKey = 'access_token';
  static const _refreshKey = 'refresh_token';

  Future<String?> get accessToken => _storage.read(key: _accessKey);
  Future<String?> get refreshToken => _storage.read(key: _refreshKey);

  /// `Bearer <token>` for the Authorization header, or null when signed out. Never put tokens in a URL or log.
  Future<String?> get authorizationHeader async {
    final token = await accessToken;
    return token == null || token.isEmpty ? null : 'Bearer $token';
  }

  Future<bool> get hasSession async => (await refreshToken ?? '').isNotEmpty;

  Future<void> saveSession({required String accessToken, required String refreshToken}) async {
    await _storage.write(key: _accessKey, value: accessToken);
    await _storage.write(key: _refreshKey, value: refreshToken);
  }

  Future<void> clear() async {
    await _storage.delete(key: _accessKey);
    await _storage.delete(key: _refreshKey);
  }
}
