/// All API endpoints. Change [baseUrl] for your server.
class AppUrl {
  AppUrl._();

  /// Android emulator -> host machine. Use your PC's LAN IP on a real phone.
  static const String baseUrl = 'http://10.0.2.2:5001/api/v1';
  static const String socketUrl = 'http://10.0.2.2:5001';

  static const String login = '$baseUrl/auth/login';
  static const String refresh = '$baseUrl/auth/refresh';
  static const String logout = '$baseUrl/auth/logout';
  static const String appVersion = '$baseUrl/app/version';
  static const String appErrors = '$baseUrl/app/errors';

  /// Sent without the Authorization header (and never retried on 401).
  static const Set<String> publicEndpoints = {login, refresh, appVersion, appErrors};
}
