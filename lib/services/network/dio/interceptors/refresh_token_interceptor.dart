import 'dart:async';
import 'package:pawplan/data/providers/api/auth/token_api_provider.dart';
import 'package:pawplan/data/repositories/base/repository_barrel.dart';
import 'package:pawplan/data/store/key_value_storage.dart';
import 'package:pawplan/services/network/dio/interceptors/token_interceptor.dart';
import 'package:pawplan/utils/log.dart';
import 'package:dio/dio.dart';

class RefreshTokenInterceptor extends Interceptor {
  TokenApiProvider? _tokenApiProvider;
  final KeyValueStorage _keyValueStorage;

  static bool _isRefreshing = false;
  static final List<Completer<void>> _pendingRequests = [];

  static const int _maxRetries = 2;
  static const String _retryCountKey = 'refresh_retry_count';

  RefreshTokenInterceptor(this._keyValueStorage);

  TokenApiProvider get tokenApiProvider {
    _tokenApiProvider ??= TokenApiProvider();
    return _tokenApiProvider!;
  }

  @override
  Future<void> onResponse(
    Response response,
    ResponseInterceptorHandler handler,
  ) async {
    final statusCode = response.statusCode;
    final requestOptions = response.requestOptions;

    // Handle expired access token
    if (statusCode != 401 && statusCode != 498) {
      return handler.next(response);
    }

    // Skip token refresh for auth endpoints
    if (_isAuthEndpoint(requestOptions.path)) {
      Log.info(
        'Auth endpoint responded with $statusCode, skipping token refresh',
      );
      return handler.next(response);
    }

    final currentRetries = requestOptions.extra[_retryCountKey] ?? 0;

    if (currentRetries >= _maxRetries) {
      Log.error(
        'Max retry attempts reached for request: ${requestOptions.path}',
      );
      return handler.next(response);
    }

    try {
      await _handleAccessTokenRefresh();

      final retryResponse = await _retryRequest(
        requestOptions,
        currentRetries + 1,
      );

      return handler.resolve(retryResponse);
    } catch (refreshError) {
      Log.error('Token refresh failed: $refreshError');

      await _handleLogout();
      return handler.next(response);
    }
  }

  /// Checks if the request path is an auth-related endpoint that should not trigger token refresh
  bool _isAuthEndpoint(String path) {
    const authPaths = [
      '/auth/login',
      '/auth/register',
      '/auth/signup',
      '/auth/forgot-password',
      '/auth/reset-password',
      '/auth/verify',
      '/auth/resend-otp',
      '/auth/refresh-token',
    ];

    final normalizedPath = path.toLowerCase();
    return authPaths.any((authPath) => normalizedPath.contains(authPath));
  }

  /// Handles access token refresh
  Future<void> _handleAccessTokenRefresh() async {
    if (_isRefreshing) {
      await _waitForRefreshCompletion();
      return;
    }

    _isRefreshing = true;

    try {
      Log.info('Refreshing access token...');

      await tokenApiProvider.refreshAccessToken();

      Log.info('Access token refreshed successfully');

      _completePendingRequests();
    } catch (e) {
      Log.error('Access token refresh failed: $e');
      _completePendingRequestsWithError(e);
      rethrow;
    } finally {
      _isRefreshing = false;
    }
  }

  Future<void> _waitForRefreshCompletion() async {
    final completer = Completer<void>();
    _pendingRequests.add(completer);
    return completer.future;
  }

  void _completePendingRequests() {
    for (final completer in _pendingRequests) {
      if (!completer.isCompleted) {
        completer.complete();
      }
    }
    _pendingRequests.clear();
  }

  void _completePendingRequestsWithError(dynamic error) {
    for (final completer in _pendingRequests) {
      if (!completer.isCompleted) {
        completer.completeError(error);
      }
    }
    _pendingRequests.clear();
  }

  Future<Response> _retryRequest(
    RequestOptions requestOptions,
    int retryCount,
  ) async {
    requestOptions.extra[_retryCountKey] = retryCount;

    await _updateRequestHeaders(requestOptions);

    Log.info('Retrying request (attempt $retryCount): ${requestOptions.path}');

    final retryDio = Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        responseType: ResponseType.json,
        validateStatus: (int? status) => true,
      ),
    );

    retryDio.interceptors.addAll([TokenInterceptor(_keyValueStorage)]);

    return await retryDio.fetch(requestOptions);
  }

  Future<void> _updateRequestHeaders(RequestOptions options) async {
    final userToken = _keyValueStorage.retrieveString(StorageKeys.accessToken);

    if (userToken != null && userToken.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $userToken';
    }
  }

  Future<void> _handleLogout() async {
    try {
      Log.info('Token refresh failed, logging out user...');

      await _keyValueStorage.clear();
      await AppRepositoryBarrel().resetAll();

      // NavigationHelper.removeAllAndNavigateTo(Routes.splash);
    } catch (e) {
      Log.error('Error during logout: $e');
    }
  }
}
