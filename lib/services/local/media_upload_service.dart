import 'dart:io';

import 'package:pawplan/core/enums/enums.dart';
import 'package:pawplan/data/models/data_models/file/upload_item/uploaded_media_data.dart';
import 'package:pawplan/data/repositories/base/repository_barrel.dart';
import 'package:pawplan/data/repositories/file/file_repository.dart';

import 'image_picker_service.dart';

class MediaUploadService {
  MediaUploadService._internal();

  static final MediaUploadService _instance = MediaUploadService._internal();

  factory MediaUploadService() => _instance;

  Future<List<UploadedMediaData>> uploadMediaList(
    List<MediaItem> mediaList, {
    required UploadPurpose purpose,
    void Function(UploadItem uploadItem)? onUploadStarted,
  }) async {
    final List<UploadedMediaData> uploadedFiles = [];

    for (int index = 0; index < mediaList.length; index++) {
      final media = mediaList[index];

      final file = File(media.mediaPath);
      final fileName = media.name;
      final contentType = getMediaContentType(media.mediaPath, media.mediaType);

      if (!media.isLocal) {
        if (media.mediaKey != null && media.mediaKey!.isNotEmpty) {
          // final fileSizeBytes = await file.exists() ? await file.length() : 0;

          uploadedFiles.add(
            UploadedMediaData(
              fileKey: media.mediaKey!,
              fileName: fileName!,
              fileContentType: contentType,
              fileSizeBytes: media.sizeBytes ?? 0,
            ),
          );
        }
        continue;
      }

      if (!await file.exists()) {
        throw Exception('File not found: ${media.mediaPath}');
      }

      final fileBytes = await file.readAsBytes();
      final uploadType = _mapPickedMediaTypeToUploadType(media.mediaType);
      final fileSizeBytes = await file.length();
      final uploadItem = UploadItem(type: uploadType, index: index);

      onUploadStarted?.call(uploadItem);

      await repos.fileRepo.uploadFile(
        fileName!,
        fileBytes,
        contentType,
        purpose,
        uploadType,
        index,
      );

      final uploads = repos.fileRepo.$uploadSubject.valueOrNull ?? {};
      final uploadState = uploads[uploadItem];

      if (uploadState == null || uploadState.cloudflareKey == null) {
        throw Exception('Failed to upload file: $fileName');
      }

      uploadedFiles.add(
        UploadedMediaData(
          fileKey: uploadState.cloudflareKey!,
          fileName: fileName,
          fileContentType: contentType,
          fileSizeBytes: fileSizeBytes,
        ),
      );
    }

    return uploadedFiles;
  }

  UploadFileType _mapPickedMediaTypeToUploadType(PickedMediaType type) {
    switch (type) {
      case PickedMediaType.image:
        return UploadFileType.primary;
      case PickedMediaType.video:
        return UploadFileType.video;
      case PickedMediaType.audio:
        return UploadFileType.audio;
      case PickedMediaType.docs:
      case PickedMediaType.pdf:
        return UploadFileType.document;
    }
  }
}

enum UploadPurpose {
  schoolLogo,
  resource,
  assignmentFile,
  assignmentSubmission,
}

extension UploadPurposeX on UploadPurpose {
  String get value {
    switch (this) {
      case UploadPurpose.schoolLogo:
        return 'school-logo';
      case UploadPurpose.resource:
        return 'resource';
      case UploadPurpose.assignmentFile:
        return 'assignment-file';
      case UploadPurpose.assignmentSubmission:
        return 'assignment-submission';
    }
  }
}
