import 'package:pawplan/core/app_assets/assets.gen.dart';
import 'package:pawplan/core/enums/enums.dart';

/// Supported image file extensions for picker/upload validation.
const List<String> kImageExtensions = <String>[
  'jpg',
  'jpeg',
  'png',
  'gif',
  'webp',
  'bmp',
  'svg',
  'heic',
  'heif',
];

/// Supported document file extensions for picker/upload validation.
const List<String> kDocumentExtensions = <String>[
  'pdf',
  'doc',
  'docx',
  'xls',
  'xlsx',
  'ppt',
  'pptx',
  'txt',
  'csv',
  'rtf',
];

/// Supported audio file extensions for picker/upload validation.
const List<String> kAudioExtensions = <String>[
  'mp3',
  'wav',
  'ogg',
  'aac',
  'flac',
  'm4a',
];

/// Supported video file extensions for picker/upload validation.
const List<String> kVideoExtensions = <String>[
  'mp4',
  'm3u8',
  'mov',
  'avi',
  'mkv',
  'webm',
  '3gp',
];

/// Combined extension allow-list accepted by upload flows.
const List<String> kUploadSupportedExtensions = <String>[
  ...kDocumentExtensions,
  ...kAudioExtensions,
  ...kImageExtensions,
  ...kVideoExtensions,
];

/// Resolves file extension from path/URL while handling query fragments.
String _extractFileExtension(String value) {
  if (value.trim().isEmpty) return '';
  final parsed = Uri.tryParse(value);
  final path = (parsed?.path ?? value).split('?').first.split('#').first;
  if (!path.contains('.')) return '';
  return path.split('.').last.toLowerCase();
}

bool isImage(String value) =>
    kImageExtensions.contains(_extractFileExtension(value));

bool isDocument(String value) =>
    kDocumentExtensions.contains(_extractFileExtension(value));

bool isPdf(String value) => _extractFileExtension(value) == 'pdf';

bool isAudio(String value) =>
    kAudioExtensions.contains(_extractFileExtension(value));

bool isVideo(String value) =>
    kVideoExtensions.contains(_extractFileExtension(value));

/// Infers [PickedMediaType] from mime type first, then extension fallback.
PickedMediaType mediaTypeFromFile({
  required String fileName,
  String? mimeType,
}) {
  final lowerMime = mimeType?.toLowerCase() ?? '';
  if (lowerMime.contains('pdf')) return PickedMediaType.pdf;
  if (lowerMime.startsWith('image/')) return PickedMediaType.image;
  if (lowerMime.startsWith('video/')) return PickedMediaType.video;
  if (lowerMime.startsWith('audio/')) return PickedMediaType.audio;

  if (isImage(fileName)) return PickedMediaType.image;
  if (isVideo(fileName)) return PickedMediaType.video;
  if (isAudio(fileName)) return PickedMediaType.audio;
  if (isPdf(fileName)) return PickedMediaType.pdf;
  return PickedMediaType.docs;
}

/// Infers media type for remote files using key/URL/name with MIME fallback.
PickedMediaType mediaTypeFromRemoteFile({
  String? fileKey,
  String? fileUrl,
  String? fileName,
  String? mimeType,
  String? fallbackName,
}) {
  final lowerMime = mimeType?.toLowerCase() ?? '';
  if (lowerMime.contains('pdf')) return PickedMediaType.pdf;
  if (lowerMime.startsWith('image/')) return PickedMediaType.image;
  if (lowerMime.startsWith('video/')) return PickedMediaType.video;
  if (lowerMime.startsWith('audio/')) return PickedMediaType.audio;

  final List<String> candidates = <String>[
    fileKey ?? '',
    fileUrl ?? '',
    fileName ?? '',
    fallbackName ?? '',
  ];

  for (final String candidate in candidates) {
    if (candidate.trim().isEmpty) {
      continue;
    }

    if (isImage(candidate)) return PickedMediaType.image;
    if (isVideo(candidate)) return PickedMediaType.video;
    if (isAudio(candidate)) return PickedMediaType.audio;
    if (isPdf(candidate)) return PickedMediaType.pdf;
  }

  return PickedMediaType.docs;
}

/// Returns themed icon asset path for a media type.
String mediaTypeIconPath(PickedMediaType type) {
  switch (type) {
    case PickedMediaType.image:
      return Assets.images.svgIcons.galleryIcon;
    case PickedMediaType.video:
      return Assets.images.svgIcons.videocameraIcon;
    case PickedMediaType.audio:
      return Assets.images.svgIcons.soundwaveIcon;
    case PickedMediaType.docs:
    case PickedMediaType.pdf:
      return Assets.images.svgIcons.documentIcon;
  }
}
