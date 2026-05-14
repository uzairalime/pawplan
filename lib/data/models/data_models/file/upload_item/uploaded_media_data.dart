import 'package:freezed_annotation/freezed_annotation.dart';

part 'uploaded_media_data.freezed.dart';

part 'uploaded_media_data.g.dart';

@freezed
abstract class UploadedMediaData with _$UploadedMediaData {
  const factory UploadedMediaData({
    required String fileKey,
    required String fileName,
    required String fileContentType,
    required int fileSizeBytes,
  }) = _UploadedMediaData;

  factory UploadedMediaData.fromJson(Map<String, dynamic> json) =>
      _$UploadedMediaDataFromJson(json);
}
