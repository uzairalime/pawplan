import 'package:dio/dio.dart';
import 'package:pawplan/utils/log.dart';

class LoggingInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.extra['startTime'] = DateTime.now();
    Log.info(
      'Request => [${options.method}] ${options.uri}\n',
      // 'Headers: ${options.headers}',
    );

    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    final startTime = response.requestOptions.extra['startTime'] as DateTime?;
    final elapsed = startTime != null
        ? DateTime.now().difference(startTime).inMilliseconds
        : 0;

    Log.info(
      'Response <= [${response.requestOptions.method}] ${response.requestOptions.uri}\n'
      // 'Headers: ${response.headers.map}\n'
      'Time Elapsed: $elapsed ms',
    );

    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    Log.error(
      'Error => [${err.requestOptions.method}] ${err.requestOptions.uri}\n'
      'Message: ${err.message}',
      err.error,
      err.stackTrace,
      DateTime.now(),
    );

    super.onError(err, handler);
  }
}
