import 'package:pawplan/data/models/data_models/api_response/api_response.dart';
import 'package:dio/dio.dart' show Response;
// import 'package:pawplan/data/models/data_models/api_response/api_response.dart';
import 'package:pawplan/services/network/dio/dio_client.dart';
import 'package:pawplan/services/network/network_service.dart';

enum RequestType { GET, POST, PUT, DELETE, PATCH }

class BaseApiProvider {
  final NetworkService dio = NetworkService(DioClient());

  Future<ApiResponse<T>> _requestHandler<T>(
    RequestType method,
    String url, {
    dynamic data,
    bool ignoreData = false,
  }) async {
    try {
      Response response;
      switch (method) {
        case RequestType.POST:
          response = await dio.post(url, data: data);
          break;
        case RequestType.PUT:
          response = await dio.put(url, data: data);
          break;
        case RequestType.PATCH:
          response = await dio.patch(url, data: data);
          break;
        case RequestType.DELETE:
          response = await dio.delete(url, data: data);
          break;
        case RequestType.GET:
          response = await dio.get(url);
      }

      return ApiResponse.fromJson<T>(
        statusCode: response.statusCode ?? 0,
        response.data, ignoreData: ignoreData);
    } catch (e) {
      rethrow;
    }
  }

  Future<ApiResponse<T>> postRequest<T>(
    String url, {
    dynamic data,
    bool ignoreData = false,
  }) async {
    return _requestHandler<T>(
      RequestType.POST,
      url,
      data: data,
      ignoreData: ignoreData,
    );
  }

  Future<ApiResponse<T>> getRequest<T>(
    String url, {
    bool ignoreData = false,
  }) async {
    return _requestHandler<T>(RequestType.GET, url, ignoreData: ignoreData);
  }

  Future<ApiResponse<T>> putRequest<T>(
    String url, {
    dynamic data,
    bool ignoreData = false,
  }) async {
    return _requestHandler<T>(
      RequestType.PUT,
      url,
      data: data,
      ignoreData: ignoreData,
    );
  }

  Future<ApiResponse<T>> deleteRequest<T>(
    String url, {
    Map<String, dynamic>? data,
    bool ignoreData = false,
  }) async {
    return _requestHandler<T>(
      RequestType.DELETE,
      url,
      data: data,
      ignoreData: ignoreData,
    );
  }

  Future<ApiResponse<T>> patchRequest<T>(
    String url, {
    Map<String, dynamic>? data,
    bool ignoreData = false,
  }) async {
    return _requestHandler<T>(
      RequestType.PATCH,
      url,
      data: data,
      ignoreData: ignoreData,
    );
  }

  // Future<GooglePlaces> getPlaces(String url) async {
  //   try {
  //     final response = await dio.get(url);
  //     final parsedResponse = GooglePlaces.fromJson(response.data);
  //     return parsedResponse;
  //   } catch (e) {
  //     rethrow;
  //   }
  // }

  // Future<Response> getGeoCodingLocation(String url) async {
  //   try {
  //     final response = await dio.get(url);
  //     return response;
  //   } catch (e) {
  //     rethrow;
  //   }
  // }
}
