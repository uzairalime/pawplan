import 'dart:typed_data';

import 'package:pawplan/core/enums/enums.dart';
import 'package:pawplan/data/models/data_models/api_response/api_response.dart';
import 'package:pawplan/data/providers/api/file/file_api_provider.dart';
import 'package:pawplan/services/local/media_upload_service.dart';
import 'package:rxdart/rxdart.dart';

class FileRepository {
  FileRepository._internal();

  static final FileRepository _instance = FileRepository._internal();

  factory FileRepository() => _instance;

  final FilesApiProvider _filesApiProvider = FilesApiProvider();

  /// Upload state stream
  final BehaviorSubject<Map<UploadItem, UploadState>> $uploadSubject =
      BehaviorSubject<Map<UploadItem, UploadState>>.seeded({});

  /// Upload a file
  Future<void> uploadFile(
    String fileName,
    Uint8List fileBytes,
    String contentType,
    UploadPurpose purpose,
    UploadFileType type,
    int index,
  ) async {
    final UploadItem item = UploadItem(type: type, index: index);

    Map<UploadItem, UploadState> currentUploads =
        $uploadSubject.valueOrNull ?? {};

    try {
      currentUploads[item] = UploadState(progress: 0.0);
      $uploadSubject.add(currentUploads);

      /// STEP 1: Get presigned upload URL
      final urlResponse = await _filesApiProvider.getUploadUrl(
        fileName: fileName,
        contentType: contentType,
        fileSize: fileBytes.length,
        purpose: purpose.value,
      );

      if (!urlResponse.success || urlResponse.data == null) {
        throw Exception(urlResponse.message);
      }

      final uploadUrl = urlResponse.data!;

      /// STEP 2: Upload file to Cloudflare
      final success = await _filesApiProvider.uploadToCloudflare(
        presignedUrl: uploadUrl.url,
        fileBytes: fileBytes,
        contentType: contentType,
        onProgress: (sent, total) {
          final progress = (sent / total).clamp(0.0, 1.0);

          currentUploads[item] = UploadState(progress: progress);
          $uploadSubject.add(currentUploads);
        },
      );

      if (!success) {
        throw Exception("Upload failed");
      }

      /// Upload complete
      currentUploads[item] = UploadState(
        progress: 1.0,
        cloudflareKey: uploadUrl.key,
      );

      $uploadSubject.add(currentUploads);
    } catch (error) {
      currentUploads[item] = UploadState(progress: 0.0, error: error);
      $uploadSubject.add(currentUploads);
    }
  }

  /// Returns a generic presigned upload payload for shared upload services.
  Future<ApiResponse<Map<String, dynamic>>> getUploadPresignedUrl({
    required String fileName,
    required String contentType,
    required int fileSize,
    required String purpose,
  }) async {
    final response = await _filesApiProvider.getUploadUrl(
      fileName: fileName,
      contentType: contentType,
      fileSize: fileSize,
      purpose: purpose,
    );

    if (!response.success || response.data == null) {
      return ApiResponse<Map<String, dynamic>>(
        code: response.code,
        success: false,
        message: response.message,
        errorMessage: response.errorMessage,
      );
    }

    return ApiResponse<Map<String, dynamic>>(
      code: response.code,
      success: true,
      message: response.message,
      errorMessage: response.errorMessage,
      data: {
        'url': response.data!.url,
        'key': response.data!.key,
      },
    );
  }

  Future<void> deleteUpload(UploadItem item) async {
    Map<UploadItem, UploadState> currentUploads =
        $uploadSubject.valueOrNull ?? {};

    final uploadState = currentUploads[item];

    if (uploadState == null) return;

    final key = uploadState.cloudflareKey;

    try {
      if (key != null && key.isNotEmpty) {
        final response = await _filesApiProvider.deleteFile(fileName: key);

        if (!response.success) {
          throw Exception(response.message);
        }
      }

      currentUploads.remove(item);
      $uploadSubject.add(currentUploads);
    } catch (error) {
      currentUploads[item] = UploadState(
        progress: uploadState.progress,
        cloudflareKey: uploadState.cloudflareKey,
        error: error,
      );

      $uploadSubject.add(currentUploads);
    }
  }

  void resetSubject() {
    $uploadSubject.add({});
  }
}

class UploadState {
  final double progress;
  final String? cloudflareKey;
  final dynamic error;

  UploadState({required this.progress, this.cloudflareKey, this.error});

  bool get isError => error != null;

  bool get isComplete => progress == 1.0 && cloudflareKey != null;
}

class UploadItem {
  final UploadFileType type;
  final int index;

  UploadItem({required this.type, required this.index});

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UploadItem &&
          runtimeType == other.runtimeType &&
          type == other.type &&
          index == other.index;

  @override
  int get hashCode => type.hashCode ^ index.hashCode;
}
