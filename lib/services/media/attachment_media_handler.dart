import 'package:pawplan/core/enums/enums.dart';
import 'package:pawplan/screens/common/attachment_document_preview_screen.dart';
import 'package:pawplan/screens/common/attachment_image_preview_screen.dart';
import 'package:pawplan/utils/media_utils.dart';
import 'package:pawplan/utils/toast_message.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

/// Centralizes how remote media attachments are opened across the app.
class AttachmentMediaHandler {
  /// Opens an attachment using the correct UX for its media type.
  Future<void> openAttachment({
    required BuildContext context,
    required String title,
    required String downloadUrl,
    String? fileKey,
    String? fileName,
    String? mimeType,
    PickedMediaType? mediaType,
  }) async {
    final String normalizedUrl = downloadUrl.trim();
    final Uri? uri = Uri.tryParse(normalizedUrl);

    if (normalizedUrl.isEmpty || uri == null || !uri.hasScheme) {
      await ToastMessage.show(msg: 'Attachment URL is not available.');
      return;
    }

    final PickedMediaType resolvedMediaType =
        mediaType ??
        mediaTypeFromRemoteFile(
          fileKey: fileKey,
          fileUrl: normalizedUrl,
          fileName: fileName,
          mimeType: mimeType,
          fallbackName: title,
        );

    if (resolvedMediaType == PickedMediaType.image) {
      await showDialog<void>(
        context: context,
        barrierDismissible: true,
        barrierColor: Colors.black.withValues(alpha: 0.72),
        builder: (BuildContext dialogContext) =>
            AttachmentImagePreviewScreen(imageUrl: normalizedUrl, title: title),
      );
      return;
    }

    final String previewTarget =
        '${fileKey ?? ''} ${fileName ?? ''} $title $normalizedUrl';

    if (resolvedMediaType == PickedMediaType.pdf ||
        (resolvedMediaType == PickedMediaType.docs &&
            previewTarget.toLowerCase().contains('.txt'))) {
      await showDialog<void>(
        context: context,
        barrierDismissible: true,
        barrierColor: Colors.black.withValues(alpha: 0.72),
        builder: (BuildContext dialogContext) =>
            AttachmentDocumentPreviewScreen(
              documentUrl: normalizedUrl,
              title: title,
            ),
      );
      return;
    }

    final LaunchMode preferredMode = switch (resolvedMediaType) {
      PickedMediaType.video => LaunchMode.inAppBrowserView,
      PickedMediaType.audio => LaunchMode.inAppBrowserView,
      PickedMediaType.docs => LaunchMode.externalApplication,
      PickedMediaType.pdf => LaunchMode.inAppBrowserView,
      PickedMediaType.image => LaunchMode.inAppBrowserView,
    };

    final bool launched = await _launchWithFallback(
      uri,
      preferredMode: preferredMode,
    );

    if (!launched) {
      await ToastMessage.show(msg: 'Unable to open this attachment.');
    }
  }

  /// Falls back to browser/webview modes when the preferred launcher is unavailable.
  Future<bool> _launchWithFallback(
    Uri uri, {
    required LaunchMode preferredMode,
  }) async {
    if (await launchUrl(uri, mode: preferredMode)) {
      return true;
    }

    if (preferredMode != LaunchMode.platformDefault &&
        await launchUrl(uri, mode: LaunchMode.platformDefault)) {
      return true;
    }

    return launchUrl(uri, mode: LaunchMode.inAppBrowserView);
  }
}
