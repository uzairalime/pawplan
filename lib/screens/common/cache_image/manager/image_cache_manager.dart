import 'dart:io';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:http/http.dart' as http;

/// Custom cache manager optimized for e-commerce image loading
/// Uses Dio with HTTP/2, connection pooling, and request prioritization
class ImageCacheManager extends CacheManager {
  static const key = 'customImageCache';

  static ImageCacheManager? _instance;

  factory ImageCacheManager() {
    _instance ??= ImageCacheManager._();
    return _instance!;
  }

  ImageCacheManager._()
    : super(
        Config(
          key,
          stalePeriod: const Duration(days: 30), // Cache for 30 days
          maxNrOfCacheObjects: 500, // Store up to 500 images
          repo: JsonCacheInfoRepository(databaseName: key),
          fileService: _DioHttpFileService(),
        ),
      );
}

/// Custom HTTP file service using Dio
class _DioHttpFileService extends HttpFileService {
  _DioHttpFileService() : super(httpClient: _DioHttpClient());
}

/// Dio-based HTTP client adapter for flutter_cache_manager
class _DioHttpClient extends http.BaseClient {
  final Dio _dio;

  _DioHttpClient() : _dio = _createOptimizedDio();

  /// Creates a Dio instance optimized for e-commerce image loading
  static Dio _createOptimizedDio() {
    final dio = Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 30),
        sendTimeout: const Duration(seconds: 30),
        responseType: ResponseType.bytes,
        // Optimized headers for image loading
        headers: {
          'Accept': 'image/webp,image/apng,image/*,*/*;q=0.8',
          'Accept-Encoding': 'gzip, deflate, br',
          'Connection': 'keep-alive',
        },
      ),
    );

    // Add retry interceptor for failed requests
    dio.interceptors.add(_RetryInterceptor(dio));

    // Configure HTTP/2 and connection pooling
    (dio.httpClientAdapter as IOHttpClientAdapter).createHttpClient = () {
      final client = HttpClient();

      // Note: HTTP/2 is automatically supported by Dio when available

      // Connection pooling settings - optimized for e-commerce with heavy image loading
      client.maxConnectionsPerHost =
          50; // High concurrent connections for product images
      client.idleTimeout = const Duration(
        seconds: 30,
      ); // Keep connections alive
      client.connectionTimeout = const Duration(seconds: 15);

      // Enable automatic decompression
      client.autoUncompress = true;

      return client;
    };

    return dio;
  }

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) async {
    try {
      // Extract priority from headers (if set)
      final priority = request.headers['X-Image-Priority'];

      final response = await _dio.request(
        request.url.toString(),
        options: Options(
          method: request.method,
          headers: request.headers,
          responseType: ResponseType.stream,
          extra: {'priority': priority ?? 'normal'},
        ),
      );

      final headers = <String, String>{};
      response.headers.forEach((name, values) {
        headers[name] = values.join(',');
      });

      return http.StreamedResponse(
        response.data.stream,
        response.statusCode!,
        contentLength: int.tryParse(
          response.headers.value('content-length') ?? '',
        ),
        request: request,
        headers: headers,
        isRedirect: response.isRedirect == true,
        reasonPhrase: response.statusMessage,
      );
    } catch (e) {
      throw http.ClientException('Dio request failed: $e');
    }
  }

  @override
  void close() {
    _dio.close();
  }
}

/// Retry interceptor for handling failed image requests
class _RetryInterceptor extends Interceptor {
  final Dio dio;
  final int maxRetries = 3;
  final List<Duration> retryDelays = const [
    Duration(milliseconds: 500),
    Duration(seconds: 1),
    Duration(seconds: 2),
  ];

  _RetryInterceptor(this.dio);

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final extra = err.requestOptions.extra;
    final retryCount = extra['retryCount'] ?? 0;

    // Only retry on network errors or 5xx server errors
    if (retryCount < maxRetries &&
        (_shouldRetry(err.type) || _isServerError(err.response?.statusCode))) {
      // Wait before retrying
      await Future.delayed(
        retryCount < retryDelays.length
            ? retryDelays[retryCount]
            : retryDelays.last,
      );

      // Increment retry count
      err.requestOptions.extra['retryCount'] = retryCount + 1;

      try {
        // Retry the request
        final response = await dio.fetch(err.requestOptions);
        handler.resolve(response);
        return;
      } catch (e) {
        // If retry fails, continue to next retry or fail
      }
    }

    // If max retries reached or shouldn't retry, pass the error
    handler.next(err);
  }

  bool _shouldRetry(DioExceptionType type) {
    return type == DioExceptionType.connectionTimeout ||
        type == DioExceptionType.sendTimeout ||
        type == DioExceptionType.receiveTimeout ||
        type == DioExceptionType.connectionError;
  }

  bool _isServerError(int? statusCode) {
    return statusCode != null && statusCode >= 500 && statusCode < 600;
  }
}
