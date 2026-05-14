// ignore_for_file: always_specify_types

import 'dart:typed_data';

import 'package:pawplan/services/network/dio/dio_client.dart';
import 'package:dio/dio.dart';

class NetworkService {
  final DioClient dioClient;

  NetworkService._internal(this.dioClient);

  static NetworkService? _instance;

  factory NetworkService(DioClient dioClient) {
    return _instance ??= NetworkService._internal(dioClient);
  }

  Future<Response> get(
    String url, {
    Map<String, dynamic>? data,
    Map<String, dynamic>? headers,
  }) async {
    return dioClient.get(url, data: data, headers: headers);
  }

  Future<Response> post(
    String url, {
    var data,
    Map<String, dynamic>? headers,
  }) async {
    return dioClient.post(url, data: data, headers: headers);
  }

  Future<Response> postStream(
    String url, {
    var data,
    Map<String, dynamic>? headers,
  }) async {
    return dioClient.postStream(url, data: data, headers: headers);
  }

  Future<Response> put(
    String url, {
    var data,
    Map<String, dynamic>? headers,
  }) async {
    return dioClient.put(url, data: data, headers: headers);
  }

  Future<Response> delete(
    String url, {
    Map<String, dynamic>? data,
    Map<String, dynamic>? headers,
  }) async {
    return dioClient.delete(url, data: data, headers: headers);
  }

  Future<Response> patch(
    String url, {
    var data,
    Map<String, dynamic>? headers,
  }) async {
    return dioClient.patch(url, data: data, headers: headers);
  }

  Future<Response> uploadFile(
    String url, {
    required MultipartFile file,
    Map<String, dynamic>? headers,
    required Function(int, int) onProgress,
  }) async {
    return dioClient.uploadFile(
      url,
      file: file,
      headers: headers,
      onProgress: onProgress,
    );
  }

  Future<Uint8List> download(
    String url, {
    Map<String, dynamic>? headers,
    Function(int, int)? onReceiveProgress,
  }) async {
    return dioClient.download(
      url,
      headers: headers,
      onReceiveProgress: onReceiveProgress,
    );
  }

  Future<Response> putFile(
    String url, {
    required Uint8List fileBytes,
    required String contentType,
    Function(int, int)? onProgress,
    CancelToken? cancelToken,
  }) async {
    return dioClient.putFile(
      url,
      fileBytes: fileBytes,
      contentType: contentType,
      onProgress: onProgress,
      cancelToken: cancelToken,
    );
  }
}
