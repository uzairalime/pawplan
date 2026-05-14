import 'package:freezed_annotation/freezed_annotation.dart';

part 'cloudflare_upload_url.freezed.dart';

@freezed
abstract class CloudflareUploadUrl with _$CloudflareUploadUrl {
  const factory CloudflareUploadUrl({
    required String key,
    required String url,
  }) = _CloudflareUploadUrl;

  factory CloudflareUploadUrl.fromJson(Map<String, dynamic> json) {
    return CloudflareUploadUrl(
      key: (json['key'] ?? json['mediaKey'] ?? '').toString(),
      url: (json['uploadUrl'] ?? json['url'] ?? '').toString(),
    );
  }
}
