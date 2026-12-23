/// App-wide constants. No secrets here — never put keys or tokens in the app.
class AppConfig {
  AppConfig._();

  static const String appName = 'Seliven';
  static const Duration connectTimeout = Duration(seconds: 15);
  static const Duration apiTimeout = Duration(seconds: 30);
  static const Duration splashMinDuration = Duration(milliseconds: 600);

  /// The offline queue is sent at least this often while the app is open.
  static const Duration syncInterval = Duration(minutes: 2);

  /// Max events per sync request (the server accepts 30).
  static const int syncBatch = 30;

  /// A new app build is looked for at start and then at most this often.
  static const Duration updateCheckInterval = Duration(hours: 6);

  /// Problem reports: most per app start, and most kept on the phone while offline.
  static const int maxErrorReports = 10;
}
