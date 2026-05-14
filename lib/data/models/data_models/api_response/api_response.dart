import 'package:pawplan/data/models/index.dart';

class ApiResponse<T> {
  final int code;
  final bool success;
  final String message;
  final String errorMessage;
  final T? data;
  final Map<String, dynamic>? meta;

  ApiResponse({
    required this.code,
    required this.success,
    required this.message,
    this.errorMessage = '',
    this.data,
    this.meta,
  });

  static ApiResponse<T> fromJson<T>(
    Map<String, dynamic> json, {
    bool ignoreData = false,
    int statusCode = 200,
  }) {
    final dynamic dataJson = json['data'];

    dynamic parsedData;

    if (ignoreData) {
      parsedData = null;
    } else if (dataJson is Map<String, dynamic> &&
        T.toString() == 'Map<String, dynamic>') {
      parsedData = Map<String, dynamic>.from(dataJson);
    } else {
      parsedData = DataFactory.parseData<T>(dataJson);
    }

    return ApiResponse<T>(
      code: statusCode,
      success: statusCode >= 200 && statusCode <= 300,
      message:
          json['message'] ??
          (dataJson is Map<String, dynamic> ? dataJson['message'] : null) ??
          '',
      errorMessage: json['error'] != null
          ? (json['error']['message'] ?? 'An error occurred')
          : '',
      data: parsedData as T?,
      meta: (dataJson is Map && dataJson['meta'] is Map)
          ? Map<String, dynamic>.from(dataJson['meta'] as Map)
          : null,
    );
  }
}
