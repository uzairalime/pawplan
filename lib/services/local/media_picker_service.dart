import 'dart:io';
import 'dart:typed_data';

import 'package:pawplan/core/enums/enums.dart';
import 'package:pawplan/utils/media_utils.dart';
import 'package:pawplan/utils/toast_message.dart';
import 'package:file_picker/file_picker.dart';
import 'package:mime/mime.dart';

/// Describes the file restrictions a feature wants the picker to enforce.
class UploadFilePickerSpec {
  final List<String> allowedExtensions;
  final int maxFileSizeBytes;
  final FileType pickerType;

  const UploadFilePickerSpec({
    this.allowedExtensions = kUploadSupportedExtensions,
    this.maxFileSizeBytes = 5 * 1024 * 1024, // 5 MB
    this.pickerType = FileType.custom,
  });
}

class PickedLocalFile {
  final String name;
  final int size;
  final Uint8List bytes;
  final String contentType;
  final PickedMediaType mediaType;
  final String? path;

  const PickedLocalFile({
    required this.name,
    required this.size,
    required this.bytes,
    required this.contentType,
    required this.mediaType,
    this.path,
  });
}

class MediaPickerService {
  const MediaPickerService();

  /// Opens a generic picker for supported upload file types.
  Future<PickedLocalFile?> pickSingleUploadFile({
    UploadFilePickerSpec spec = const UploadFilePickerSpec(),
  }) async {
    final FilePickerResult? result = await FilePicker.platform.pickFiles(
      allowMultiple: false,
      withData: false,
      type: spec.pickerType,
      allowedExtensions: spec.pickerType == FileType.custom
          ? spec.allowedExtensions
          : null,
    );

    if (result == null || result.files.isEmpty) {
      return null;
    }

    final PlatformFile pickedFile = result.files.single;
    int fileSize = pickedFile.size;
    if (pickedFile.path != null) {
      final File file = File(pickedFile.path!);
      if (await file.exists()) {
        fileSize = await file.length();
      }
    }

    if (fileSize > spec.maxFileSizeBytes) {
      ToastMessage.show(
        msg:
            'File too large. Maximum size is ${spec.maxFileSizeBytes ~/ (1024 * 1024)}MB.',
      );
      return null;
    }

    Uint8List? bytes = pickedFile.bytes;
    if (bytes == null && pickedFile.path != null) {
      bytes = await File(pickedFile.path!).readAsBytes();
    }

    if (bytes == null || bytes.isEmpty) {
      return null;
    }

    fileSize = fileSize > 0 ? fileSize : bytes.length;
    if (fileSize > spec.maxFileSizeBytes) {
      ToastMessage.show(
        msg:
            'File too large. Maximum size is ${spec.maxFileSizeBytes ~/ (1024 * 1024)}MB.',
      );
      return null;
    }

    final String fileName = pickedFile.name.trim().isEmpty
        ? 'resource-file'
        : pickedFile.name;
    final String contentType =
        lookupMimeType(fileName, headerBytes: bytes) ??
        'application/octet-stream';
    final String normalizedExtension = fileName.contains('.')
        ? fileName.split('.').last.toLowerCase()
        : '';

    if (!spec.allowedExtensions.contains(normalizedExtension)) {
      ToastMessage.show(msg: 'Unsupported file type selected.');
      return null;
    }

    return PickedLocalFile(
      name: fileName,
      size: fileSize,
      bytes: bytes,
      contentType: contentType,
      mediaType: mediaTypeFromFile(fileName: fileName, mimeType: contentType),
      path: pickedFile.path,
    );
  }
}
