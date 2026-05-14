import 'dart:typed_data';

import 'package:pawplan/data/models/data_models/api_response/api_response.dart';
import 'package:pawplan/services/network/dio/dio_client.dart';
import 'package:pawplan/services/network/network_service.dart';
import 'package:dio/dio.dart';

class PresignedFileUploadRequest {
  final String fileName;
  final String contentType;
  final int fileSize;
  final String purpose;
  final Uint8List fileBytes;

  const PresignedFileUploadRequest({
    required this.fileName,
    required this.contentType,
    required this.fileSize,
    required this.purpose,
    required this.fileBytes,
  });
}

class PresignedFileUploadResult {
  final String fileKey;
  final String uploadUrl;

  const PresignedFileUploadResult({
    required this.fileKey,
    required this.uploadUrl,
  });
}

class PresignedFileUploadException implements Exception {
  final String message;

  const PresignedFileUploadException(this.message);

  @override
  String toString() => message;
}

typedef PresignedUrlFetcher =
    Future<ApiResponse<Map<String, dynamic>>> Function({
      required String fileName,
      required String contentType,
      required int fileSize,
      required String purpose,
    });

class PresignedFileUploadService {
  final NetworkService _networkService;

  PresignedFileUploadService({NetworkService? networkService})
    : _networkService = networkService ?? NetworkService(DioClient());

  /// Uploads file bytes to a presigned URL and returns the stored file key.
  Future<PresignedFileUploadResult> uploadFile({
    required PresignedFileUploadRequest request,
    required PresignedUrlFetcher fetchPresignedUrl,
    void Function(double progress)? onProgress,
    CancelToken? cancelToken,
  }) async {
    if (cancelToken?.isCancelled ?? false) {
      throw const PresignedFileUploadException('Upload cancelled.');
    }

    final ApiResponse<Map<String, dynamic>> presignedResponse =
        await fetchPresignedUrl(
          fileName: request.fileName,
          contentType: request.contentType,
          fileSize: request.fileSize,
          purpose: request.purpose,
        );

    if (!presignedResponse.success || presignedResponse.data == null) {
      throw PresignedFileUploadException(
        _resolvePresignedFailureMessage(presignedResponse),
      );
    }

    final Map<String, dynamic> data = presignedResponse.data!;
    final String uploadUrl =
        (data['url'] ?? data['presignedUrl'] ?? data['uploadUrl'])
            ?.toString() ??
        '';
    final String fileKey =
        (data['key'] ?? data['mediaKey'] ?? data['path'])?.toString() ?? '';

    if (uploadUrl.isEmpty || fileKey.isEmpty) {
      throw const PresignedFileUploadException('Invalid upload response.');
    }

    if (cancelToken?.isCancelled ?? false) {
      throw const PresignedFileUploadException('Upload cancelled.');
    }

    final Response uploadResponse = await _networkService.putFile(
      uploadUrl,
      fileBytes: request.fileBytes,
      contentType: request.contentType,
      cancelToken: cancelToken,
      onProgress: (int sent, int total) {
        if (total <= 0) {
          return;
        }
        final double ratio = (sent / total).clamp(0.0, 1.0);
        onProgress?.call(ratio);
      },
    );

    if (uploadResponse.statusCode == null ||
        uploadResponse.statusCode! < 200 ||
        uploadResponse.statusCode! >= 300) {
      throw const PresignedFileUploadException('Failed to upload file.');
    }

    if (cancelToken?.isCancelled ?? false) {
      throw const PresignedFileUploadException('Upload cancelled.');
    }

    return PresignedFileUploadResult(fileKey: fileKey, uploadUrl: uploadUrl);
  }

  /// Extracts a meaningful failure message from the presigned URL response.
  String _resolvePresignedFailureMessage(
    ApiResponse<Map<String, dynamic>> response,
  ) {
    if (response.errorMessage.isNotEmpty) {
      return response.errorMessage;
    }
    if (response.message.isNotEmpty) {
      return response.message;
    }
    return 'Failed to get upload URL.';
  }
}
