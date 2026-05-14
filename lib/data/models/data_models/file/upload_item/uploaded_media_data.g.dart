// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'uploaded_media_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UploadedMediaData _$UploadedMediaDataFromJson(Map<String, dynamic> json) =>
    _UploadedMediaData(
      fileKey: json['fileKey'] as String,
      fileName: json['fileName'] as String,
      fileContentType: json['fileContentType'] as String,
      fileSizeBytes: (json['fileSizeBytes'] as num).toInt(),
    );

Map<String, dynamic> _$UploadedMediaDataToJson(_UploadedMediaData instance) =>
    <String, dynamic>{
      'fileKey': instance.fileKey,
      'fileName': instance.fileName,
      'fileContentType': instance.fileContentType,
      'fileSizeBytes': instance.fileSizeBytes,
    };
