import 'dart:async';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_provider_straterkit2/configs/res/app_config.dart';
import 'package:flutter_provider_straterkit2/configs/res/app_url.dart';
import 'package:flutter_provider_straterkit2/data/app_excaptions.dart';
import 'package:flutter_provider_straterkit2/data/network/BaseApiServices.dart';
import 'package:flutter_provider_straterkit2/data/network/token_manager.dart';

/// JSON client for our backend. Attaches the access token, and on a 401 it refreshes once (single-flight,
/// rotating refresh token) and retries. If the refresh is rejected the session is cleared and
/// [onSessionExpired] fires. Network failures never sign the user out.
class NetworkApiService extends BaseApiServices {
  NetworkApiService({Dio? dio, TokenManager? tokenManager})
      : _dio = dio ?? Dio(),
        _tokenManager = tokenManager ?? TokenManager() {
    _dio.options
      ..connectTimeout = AppConfig.connectTimeout
      ..receiveTimeout = AppConfig.apiTimeout
      ..contentType = Headers.jsonContentType
      ..responseType = ResponseType.json;
    _dio.interceptors.add(InterceptorsWrapper(onRequest: _attachHeaders));
  }

  final Dio _dio;
  final TokenManager _tokenManager;

  /// Set by main(); fired when the session can no longer be refreshed.
  static void Function()? onSessionExpired;

  /// Set by main(); fired when the server itself failed (5xx): method, path, status.
  static void Function(String method, String path, int status)? onServerError;

  /// Shared across instances so parallel 401s trigger a single refresh call.
  static Future<bool>? _refreshing;

  static const _networkError = NetworkException('Could not reach the server. Check your internet connection.');

  Future<void> _attachHeaders(RequestOptions options, RequestInterceptorHandler handler) async {
    if (!AppUrl.publicEndpoints.contains(options.uri.toString().split('?').first)) {
      final authorization = await _tokenManager.authorizationHeader;
      if (authorization != null) options.headers[HttpHeaders.authorizationHeader] = authorization;
    }
    handler.next(options);
  }

  @override
  Future<dynamic> getGetApiResponse(String url, {Map<String, dynamic>? query}) => _send(url, () => _dio.get<dynamic>(url, queryParameters: query));

  @override
  Future<dynamic> getPostApiResponse(String url, Map<String, dynamic> data) => _send(url, () => _dio.post<dynamic>(url, data: data));

  @override
  Future<dynamic> getPutApiResponse(String url, Map<String, dynamic> data) => _send(url, () => _dio.put<dynamic>(url, data: data));

  @override
  Future<dynamic> getDeleteApiResponse(String url, [Map<String, dynamic>? data]) => _send(url, () => _dio.delete<dynamic>(url, data: data));

  /// Raw bytes (PDFs). Not on [BaseApiServices] so test fakes stay unchanged.
  Future<List<int>> getBytesApiResponse(String url, {Map<String, dynamic>? query}) async =>
      (await _send(url, () => _dio.get<List<int>>(url, queryParameters: query, options: Options(responseType: ResponseType.bytes)))) as List<int>;

  @override
  Future<dynamic> getMultipartApiResponse(String url, Map<String, String> fields, String filePath) =>
      // A FormData can be sent only once: build it per attempt (the 401 → refresh → retry path re-runs this).
  _send(url, () async => _dio.post<dynamic>(url, data: FormData.fromMap({...fields, 'file': await MultipartFile.fromFile(filePath)})));

  Future<dynamic> _send(String url, Future<Response<dynamic>> Function() request) async {
    try {
      return (await request()).data;
    } on DioException catch (e) {
      final isPublic = AppUrl.publicEndpoints.contains(url);
      if (e.response?.statusCode != HttpStatus.unauthorized || isPublic) throw _map(e);
      if (!await _refreshSession()) {
        await _expireSession();
        throw _map(e);
      }
      try {
        return (await request()).data;
      } on DioException catch (retryError) {
        if (retryError.response?.statusCode == HttpStatus.unauthorized) await _expireSession();
        throw _map(retryError);
      }
    }
  }

  /// True when new tokens were stored, false when the server rejected the refresh token.
  /// Network failures throw — they must never log the user out.
  Future<bool> _refreshSession() => _refreshing ??= _doRefresh().whenComplete(() => _refreshing = null);

  Future<bool> _doRefresh() async {
    final refreshToken = await _tokenManager.refreshToken;
    if (refreshToken == null || refreshToken.isEmpty) return false;
    try {
      final response = await _dio.post<dynamic>(AppUrl.refresh, data: {'refreshToken': refreshToken});
      final json = response.data as Map<String, dynamic>;
      // Accepts both {accessToken, ...} and {data: {accessToken, ...}}.
      final body = (json['data'] ?? json) as Map<String, dynamic>;
      await _tokenManager.saveSession(accessToken: body['accessToken'] as String, refreshToken: body['refreshToken'] as String);
      return true;
    } on DioException catch (e) {
      final status = e.response?.statusCode;
      if (status == HttpStatus.unauthorized || status == HttpStatus.badRequest) return false;
      throw _map(e);
    }
  }

  Future<void> _expireSession() async {
    await _tokenManager.clear();
    onSessionExpired?.call();
  }

  AppException _map(DioException e) {
    // Debug builds only: path + error type (no headers, bodies or tokens).
    if (kDebugMode) debugPrint('[api] ${e.type.name} ${e.requestOptions.method} ${e.requestOptions.uri.path} ${e.response?.statusCode ?? ''} ${e.error ?? ''}');
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
      case DioExceptionType.connectionError:
        return _networkError;
      default:
        break;
    }
    final res = e.response;
    if (res == null) return _networkError;
    final data = res.data;
    final code = data is Map && data['error'] is Map ? data['error']['code'] as String? : null;
    final status = res.statusCode ?? 0;
    final serverMessage = data is Map && data['message'] is String ? data['message'] as String : null;
    if (status >= 500 && e.requestOptions.uri.path != Uri.parse(AppUrl.appErrors).path) {
      onServerError?.call(e.requestOptions.method, e.requestOptions.uri.path, status);
    }
    return switch (status) {
      400 => BadRequestException(serverMessage ?? code ?? 'bad_request', code: code),
      401 => UnauthorisedException(serverMessage ?? 'Unauthorised', code),
      403 => ForbiddenException(serverMessage ?? code ?? 'forbidden', code: code),
      >= 500 => FetchDataException('Server error', code: code, statusCode: status),
      _ => AppException(serverMessage ?? code ?? 'error', code: code, statusCode: status),
    };
  }
}
