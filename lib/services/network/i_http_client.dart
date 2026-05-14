// ignore_for_file: always_specify_types

import 'package:dio/dio.dart';

abstract class IHttpClient {
  Future<Response> get(
    String url, {
    Map<String, dynamic>? data,
    Map<String, dynamic>? headers,
  });
  Future<Response> post(
    String url, {
    var data,
    Map<String, dynamic>? headers,
  });
  Future<Response> put(
    String url, {
    var data,
    Map<String, dynamic>? headers,
  });
  Future<Response> delete(
    String url, {
    Map<String, dynamic>? data,
    Map<String, dynamic>? headers,
  });
  Future<Response> patch(
    String url, {
    var data,
    Map<String, dynamic>? headers,
  });
  Future<Response> uploadFile(
    String url, {
    required MultipartFile file,
    Map<String, dynamic>? headers,
    required Function(int, int) onProgress,
  });
}
