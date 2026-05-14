import 'dart:typed_data';

import 'package:pawplan/core/app_endpoints/app_endpoints.dart';
import 'package:pawplan/data/models/data_models/api_response/api_response.dart';
import 'package:pawplan/data/models/data_models/file/cloudflare_upload_url.dart';
import 'package:pawplan/data/providers/api/base/base_api_provider.dart';
import 'package:dio/dio.dart';

class FilesApiProvider extends BaseApiProvider {
  /// Singleton instance for file-upload API calls.
  FilesApiProvider._internal();

  static final FilesApiProvider _instance = FilesApiProvider._internal();

  factory FilesApiProvider() => _instance;

  /// Step 1: Get presigned upload URL from uploads endpoint.
  Future<ApiResponse<CloudflareUploadUrl>> getUploadUrl({
    required String fileName,
    required String contentType,
    required int fileSize,
    String purpose = 'resource',
  }) async {
    final response = await postRequest<Map<String, dynamic>>(
      FileEndpoints.presignedUrl(),
      data: {
        'fileName': fileName,
        'contentType': contentType,
        'fileSize': fileSize,
        'purpose': purpose,
      },
    );

    if (!response.success || response.data == null) {
      return ApiResponse<CloudflareUploadUrl>(
        code: response.code,
        success: false,
        message: response.message,
        errorMessage: response.errorMessage,
      );
    }

    final uploadData = CloudflareUploadUrl.fromJson(response.data!);

    if (uploadData.key.isEmpty || uploadData.url.isEmpty) {
      return ApiResponse<CloudflareUploadUrl>(
        code: response.code,
        success: false,
        message: response.message,
        errorMessage: response.errorMessage,
      );
    }

    return ApiResponse<CloudflareUploadUrl>(
      code: response.code,
      success: true,
      message: response.message,
      errorMessage: response.errorMessage,
      data: uploadData,
    );
  }

  /// Step 2: Upload file directly to Cloudflare R2 using presigned URL
  Future<bool> uploadToCloudflare({
    required String presignedUrl,
    required Uint8List fileBytes,
    required String contentType,
    Function(int, int)? onProgress,
    CancelToken? cancelToken,
  }) async {
    final response = await dio.putFile(
      presignedUrl,
      fileBytes: fileBytes,
      contentType: contentType,
      onProgress: onProgress,
      cancelToken: cancelToken,
    );
    return response.statusCode == 200;
  }

  /// Deletes an uploaded file by key from backend storage.
  Future<ApiResponse<void>> deleteFile({required String fileName}) async {
    return deleteRequest(FileEndpoints.deleteUploadedFile(fileName));
  }
}
