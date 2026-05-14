import 'package:pawplan/data/store/key_value_storage.dart';
import 'package:dio/dio.dart';

class TokenInterceptor extends Interceptor {
  final KeyValueStorage pref;

  TokenInterceptor(this.pref);

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (!options.path.contains('auth')) {
      final String? token = pref.retrieveString(StorageKeys.accessToken);
      if (token != null) {
        options.headers['Authorization'] = 'Bearer $token';
      }
    }
    return handler.next(options);
  }
}
