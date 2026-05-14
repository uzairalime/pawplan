import 'dart:io';

import 'package:pawplan/services/network/dio/dio_client.dart';
import 'package:pawplan/services/network/network_service.dart';
import 'package:pawplan/utils/app_path.dart';

class FileDownloadRequest {
  final String fileUrl;
  final String fileTitle;
  final String fileType;
  final String fallbackFileName;

  const FileDownloadRequest({
    required this.fileUrl,
    required this.fileTitle,
    this.fileType = '',
    this.fallbackFileName = 'resource',
  });
}

class FileDownloadResult {
  final File localFile;

  const FileDownloadResult({required this.localFile});
}

class FileDownloadException implements Exception {
  final String message;

  const FileDownloadException(this.message);

  @override
  String toString() => message;
}

class FileDownloadService {
  final NetworkService _networkService;
  final Future<String?> Function() _downloadsPathResolver;

  FileDownloadService({
    NetworkService? networkService,
    Future<String?> Function()? downloadsPathResolver,
  }) : _networkService = networkService ?? NetworkService(DioClient()),
       _downloadsPathResolver =
           downloadsPathResolver ?? AppPath.getDownloadsPath;

  /// Downloads a remote file and stores it in the preferred downloads folder.
  Future<FileDownloadResult> downloadFile(
    FileDownloadRequest request, {
    Function(int received, int total)? onReceiveProgress,
  }) async {
    final String fileUrl = request.fileUrl.trim();
    final String fileType = request.fileType.trim();
    if (fileUrl.isEmpty) {
      throw const FileDownloadException('Invalid file URL.');
    }

    final bytes = await _networkService.download(
      fileUrl,
      headers: fileType.isEmpty
          ? null
          : <String, dynamic>{'Content-Type': fileType, 'Accept': fileType},
      onReceiveProgress: onReceiveProgress,
    );
    final String? downloadsPath = await _downloadsPathResolver();
    if (downloadsPath == null || downloadsPath.trim().isEmpty) {
      throw const FileDownloadException('Downloads folder is not accessible.');
    }

    final String fileName = _buildDownloadFileName(request);
    final File localFile = File('$downloadsPath/$fileName');
    await localFile.writeAsBytes(bytes, flush: true);

    return FileDownloadResult(localFile: localFile);
  }

  /// Builds a download filename using title, timestamp, and inferred extension.
  String _buildDownloadFileName(FileDownloadRequest request) {
    final String sanitizedTitle = _sanitizeFileName(
      request.fileTitle,
      fallbackFileName: request.fallbackFileName,
    );
    final String extension = _resolveFileExtension(request);
    final int timestamp = DateTime.now().millisecondsSinceEpoch;
    return '${sanitizedTitle}_$timestamp.$extension';
  }

  /// Removes unsupported filename characters to avoid file system failures.
  String _sanitizeFileName(String raw, {required String fallbackFileName}) {
    final String sanitized = raw
        .trim()
        .replaceAll(RegExp(r'[\\/:*?"<>|]'), '')
        .replaceAll(RegExp(r'\s+'), '_');
    if (sanitized.isEmpty) {
      return fallbackFileName;
    }
    return sanitized;
  }

  /// Resolves a file extension from URL first, then from content type hints.
  String _resolveFileExtension(FileDownloadRequest request) {
    final String urlPath = Uri.tryParse(request.fileUrl)?.path ?? '';
    final int dotIndex = urlPath.lastIndexOf('.');
    if (dotIndex != -1 && dotIndex < urlPath.length - 1) {
      final String extensionFromUrl = urlPath
          .substring(dotIndex + 1)
          .toLowerCase();
      if (extensionFromUrl.isNotEmpty) {
        return extensionFromUrl;
      }
    }

    final String normalizedType = request.fileType.trim().toLowerCase();
    if (normalizedType.contains('pdf')) return 'pdf';
    if (normalizedType.contains('video')) return 'mp4';
    if (normalizedType.contains('image') ||
        normalizedType.contains('picture')) {
      return 'jpg';
    }
    if (normalizedType.contains('audio')) return 'mp3';
    return 'bin';
  }
}
