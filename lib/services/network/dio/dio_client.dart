import 'dart:async';

import 'package:pawplan/data/store/key_value_storage.dart';
import 'package:pawplan/services/network/dio/dio_exception.dart';
import 'package:pawplan/services/network/dio/interceptors/logout_interceptor.dart';
import 'package:pawplan/services/network/dio/interceptors/refresh_token_interceptor.dart';
import 'package:pawplan/services/network/dio/interceptors/token_interceptor.dart';
import 'package:pawplan/services/network/internet_connection_service.dart';
import 'package:pawplan/utils/log.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:talker_dio_logger/talker_dio_logger_interceptor.dart';
import 'package:talker_dio_logger/talker_dio_logger_settings.dart';

class DioClient {
  late final Dio _dio;
  final KeyValueStorage keyValueStorage = KeyValueStorage();

  DioClient._internal() {
    _dio = Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 60),
        receiveTimeout: const Duration(seconds: 60),
        responseType: ResponseType.json,
        validateStatus: (int? status) => true,
      ),
    );
    _dio.interceptors.addAll([
      TalkerDioLogger(
        settings: const TalkerDioLoggerSettings(
          printRequestHeaders: false,
          printResponseData: true,
          printResponseHeaders: false,
          printResponseMessage: true,
          printResponseTime: true,
          enabled: kDebugMode,
        ),
      ),
      TokenInterceptor(keyValueStorage),
      RefreshTokenInterceptor(keyValueStorage),
      LogoutInterceptor(),
    ]);
  }

  static final DioClient _instance = DioClient._internal();

  factory DioClient() => _instance;

  Future<Response> get(
    String url, {
    Map<String, dynamic>? data,
    Map<String, dynamic>? headers,
  }) async {
    return _handleRequest(
      () => _dio.get(
        url,
        queryParameters: data,
        options: Options(headers: headers),
      ),
    );
  }

  Future<Response> post(
    String url, {
    var data,
    Map<String, dynamic>? headers,
  }) async {
    return _handleRequest(
      () => _dio.post(
        url,
        data: data,
        options: Options(headers: headers),
      ),
    );
  }

  /// Sends a POST request that returns a streamed response body.
  Future<Response> postStream(
    String url, {
    var data,
    Map<String, dynamic>? headers,
  }) async {
    return _handleRequest(
      () => _dio.post(
        url,
        data: data,
        options: Options(headers: headers, responseType: ResponseType.stream),
      ),
    );
  }

  Future<Response> put(
    String url, {
    var data,
    Map<String, dynamic>? headers,
  }) async {
    return _handleRequest(
      () => _dio.put(
        url,
        data: data,
        options: Options(headers: headers),
      ),
    );
  }

  Future<Response> delete(
    String url, {
    Map<String, dynamic>? data,
    Map<String, dynamic>? headers,
  }) async {
    return _handleRequest(
      () => _dio.delete(
        url,
        data: data,
        options: Options(headers: headers),
      ),
    );
  }

  Future<Response> patch(
    String url, {
    var data,
    Map<String, dynamic>? headers,
  }) async {
    return _handleRequest(
      () => _dio.patch(
        url,
        data: data,
        options: Options(headers: headers),
      ),
    );
  }

  Future<Response> uploadFile(
    String url, {
    required MultipartFile file,
    Map<String, dynamic>? headers,
    required Function(int, int) onProgress,
  }) async {
    final formData = FormData();

    formData.files.add(MapEntry('file', file));

    return _handleRequest(
      () => _dio.post(
        url,
        data: formData,
        onSendProgress: onProgress,
        options: Options(headers: headers),
      ),
    );
  }

  Future<Response> _handleRequest(Future<Response> Function() request) async {
    try {
      final Response response = await request();
      return response;
    } on DioException catch (err) {
      if (err.type == DioExceptionType.connectionError ||
          err.type == DioExceptionType.connectionTimeout) {
        if (!InternetConnectionService().isOnline) {
          throw 'No internet connection';
        }
      }

      final String errorMessage = DioDynamicException.fromDioError(
        err,
      ).toString();
      Log.error('API Error: $errorMessage');
      throw errorMessage;
    } catch (e) {
      Log.error('Request failed: ${e.toString()}');
      throw e.toString();
    }
  }

  Future<Uint8List> download(
    String url, {
    Map<String, dynamic>? headers,
    Function(int, int)? onReceiveProgress,
  }) async {
    try {
      final Dio downloadDio = Dio(
        BaseOptions(
          connectTimeout: const Duration(seconds: 60),
          receiveTimeout: const Duration(seconds: 60),
          responseType: ResponseType.bytes,
          validateStatus: (int? status) =>
              status != null && status >= 200 && status < 300,
        ),
      );

      final Response<List<int>> response = await downloadDio.get<List<int>>(
        url,
        options: Options(responseType: ResponseType.bytes, headers: headers),
        onReceiveProgress: onReceiveProgress,
      );
      if (response.data == null) {
        throw StateError('No data received from download request.');
      }

      downloadDio.close();
      return Uint8List.fromList(response.data!);
    } catch (e) {
      Log.error('Download failed: $e');
      rethrow;
    }
  }

  Future<Response> putFile(
    String url, {
    required Uint8List fileBytes,
    required String contentType,
    Function(int, int)? onProgress,
    CancelToken? cancelToken,
  }) async {
    try {
      final uploadDio = Dio(
        BaseOptions(
          connectTimeout: const Duration(seconds: 60),
          receiveTimeout: const Duration(seconds: 60),
          validateStatus: (status) => status != null && status < 500,
        ),
      );
      final response = await uploadDio.put(
        url,
        data: fileBytes,
        onSendProgress: onProgress,
        cancelToken: cancelToken,
        options: Options(
          headers: {
            'Content-Type': contentType,
            'Content-Length': fileBytes.length.toString(),
          },
          followRedirects: false,
        ),
      );

      uploadDio.close();
      return response;
    } catch (e) {
      Log.error('File upload to Cloudflare failed: $e');
      rethrow;
    }
  }
}
