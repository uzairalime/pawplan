import 'dart:io';

import 'package:pawplan/core/enums/enums.dart';
import 'package:pawplan/utils/toast_message.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart' hide MultipartFile;
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class ImagePickerService {
  ImagePickerService._privateConstructor();

  static final ImagePickerService _instance =
      ImagePickerService._privateConstructor();

  static ImagePickerService get instance => _instance;
  RxList<MediaItem> mediaList = <MediaItem>[].obs;
  int index = 0;

  Future<void> pickImage({
    UploadFileType uploadType = UploadFileType.primary,
    required RxString imagePath,
  }) async {
    final ImagePicker imagePicker = ImagePicker();

    XFile? image = await imagePicker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      final file = File(image.path);

      if (!await validateFileSize(file)) return;

      imagePath.value = image.path;
    }
  }

  Future<bool> validateFileSize(File file) async {
    final size = await file.length();

    // file size less then 5 MB
    if (size > 5242880) {
      ToastMessage.show(msg: 'File size must not be greater than 5 MB');
      return false;
    }

    return true;
  }

  Future<void> pickSingleDocOrImage({
    required BuildContext context,
    bool showFullScreenView = false,
  }) async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      allowMultiple: false,
      type: FileType.custom,
      allowedExtensions: [
        'jpg',
        'jpeg',
        'png',
        'webp',
        'pdf',
        'doc',
        'docx',
      ],
    );

    if (result != null && result.files.isNotEmpty) {
      final pickedFile = result.files.first;

      if (pickedFile.path == null) return;

      final File file = File(pickedFile.path!);

      if (!await validateFileSize(file)) return;

      final int fileBytes = await file.length();
      final String fileSize = formatFileSize(fileBytes);

      final extension = pickedFile.extension?.toLowerCase();

      PickedMediaType mediaType;

      switch (extension) {
        case 'jpg':
        case 'jpeg':
        case 'png':
        case 'webp':
          mediaType = PickedMediaType.image;
        case 'pdf':
          mediaType = PickedMediaType.pdf;
          break;
        case 'doc':
        case 'docx':
          mediaType = PickedMediaType.docs;
          break;
        default:
          ToastMessage.show(msg: 'Unsupported file type');
          return;
      }

      mediaList.add(
        MediaItem(
          mediaPath: file.path,
          name: pickedFile.name,
          sizeBytes: fileBytes,
          fileSize: fileSize,
          isLocal: true,
          mediaType: mediaType,
        ),
      );
      index++;
    }
  }

  Future<void> pickSingleFile({
    required BuildContext context,
    bool showFullScreenView = false,
  }) async {
    FilePickerResult? docResult = await FilePicker.platform.pickFiles(
      allowMultiple: false,
      type: FileType.custom,
      allowedExtensions: [
        'jpg',
        'jpeg',
        'png',
        'webp',
        'pdf',
        'doc',
        'docx',
        'mp3',
        'mp4',
      ],
    );

    if (docResult != null && docResult.files.isNotEmpty) {
      final pickedFile = docResult.files.first;

      if (pickedFile.path == null) return;

      final File file = File(pickedFile.path!);

      if (!await validateFileSize(file)) return;

      final int fileBytes = await file.length();
      final String fileSize = formatFileSize(fileBytes);

      final extension = pickedFile.extension?.toLowerCase();

      PickedMediaType mediaType;

      switch (extension) {
        case 'jpg':
        case 'jpeg':
        case 'png':
        case 'webp':
          mediaType = PickedMediaType.image;
        case 'pdf':
          mediaType = PickedMediaType.pdf;
          break;
        case 'doc':
        case 'docx':
          mediaType = PickedMediaType.docs;
          break;
        case 'mp3':
          mediaType = PickedMediaType.audio;
          break;
        case 'mp4':
          mediaType = PickedMediaType.video;
          break;
        default:
          ToastMessage.show(msg: 'Unsupported file type');
          return;
      }

      mediaList.add(
        MediaItem(
          mediaPath: file.path,
          name: pickedFile.name,
          sizeBytes: fileBytes,
          fileSize: fileSize,
          isLocal: true,
          mediaType: mediaType,
        ),
      );
    }
  }

  void reset() {
    mediaList.clear();
    index = 0;
  }
}

class MediaItem {
  final String mediaPath;
  final String? name;
  final int? sizeBytes;
  final String? fileSize;
  final String? mediaKey;
  final bool isLocal;
  final PickedMediaType mediaType;

  MediaItem({
    required this.mediaPath,
    this.name,
    this.sizeBytes,
    this.fileSize,
    this.mediaKey,
    required this.isLocal,
    required this.mediaType,
  });
}

String formatFileSize(int bytes, {int decimals = 1}) {
  if (bytes <= 0) return '0 B';

  const suffixes = ['B', 'KB', 'MB', 'GB', 'TB'];
  double size = bytes.toDouble();
  int i = 0;

  while (size >= 1024 && i < suffixes.length - 1) {
    size /= 1024;
    i++;
  }

  return '${size.toStringAsFixed(decimals)} ${suffixes[i]}';
}
