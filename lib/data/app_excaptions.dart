/// Errors surfaced to ViewModels. [code] is the backend's machine-readable error code (e.g. `holiday`) so the
/// UI can show a localized message.
class AppException implements Exception {
  final String message;
  final String? code;
  final int? statusCode;

  /// Transient failures (network, timeouts, 5xx) may be retried; everything else needs user action.
  final bool retryable;

  const AppException(this.message, {this.code, this.statusCode, this.retryable = false});

  @override
  String toString() => message;
}

class FetchDataException extends AppException {
  const FetchDataException(super.message, {super.code, super.statusCode}) : super(retryable: true);
}

/// The network itself failed (no route, connection lost, timed out), as opposed to a server error answer.
class NetworkException extends FetchDataException {
  const NetworkException(super.message) : super(code: 'network');
}

class BadRequestException extends AppException {
  const BadRequestException(super.message, {super.code, super.statusCode = 400});
}

class UnauthorisedException extends AppException {
  const UnauthorisedException([super.message = 'Session expired. Please sign in again.', String? code]) : super(code: code, statusCode: 401);
}

class ForbiddenException extends AppException {
  const ForbiddenException(super.message, {super.code}) : super(statusCode: 403);
}

/// Machine code of any error (for localized messages).
String errorCodeOf(Object e) => e is AppException ? (e.code ?? 'unknown') : 'unknown';
