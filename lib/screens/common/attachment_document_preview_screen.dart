import 'dart:io';

import 'package:pawplan/core/app_assets/assets.gen.dart';
import 'package:pawplan/core/theme/theme_manager.dart';
import 'package:pawplan/screens/common/app_text.dart';
import 'package:pawplan/screens/common/svg_asset_image.dart';
import 'package:pawplan/services/file_download_service.dart';
import 'package:pawplan/utils/log.dart';
import 'package:pawplan/utils/toast_message.dart';
import 'package:flutter/material.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';

/// Popup dialog viewer used for remote PDF and text-like attachments.
class AttachmentDocumentPreviewScreen extends StatefulWidget {
  final String documentUrl;
  final String title;

  const AttachmentDocumentPreviewScreen({
    super.key,
    required this.documentUrl,
    required this.title,
  });

  @override
  State<AttachmentDocumentPreviewScreen> createState() =>
      _AttachmentDocumentPreviewScreenState();
}

class _AttachmentDocumentPreviewScreenState
    extends State<AttachmentDocumentPreviewScreen> {
  late final Future<_DocumentPreviewData> _previewFuture = _loadPreviewData(
    widget.documentUrl,
  );

  /// Downloads the attachment and resolves the appropriate preview payload.
  Future<_DocumentPreviewData> _loadPreviewData(String documentUrl) async {
    final File localFile = await DefaultCacheManager().getSingleFile(
      documentUrl,
    );
    final String extension = _extractExtension(localFile.path);

    switch (extension) {
      case 'pdf':
        return _DocumentPreviewData.pdf(file: localFile);
      case 'txt':
        return _DocumentPreviewData.text(text: await localFile.readAsString());
      case 'doc':
      case 'docx':
        return const _DocumentPreviewData.unsupported(
          message: 'In-app preview is not supported for Word documents.',
        );
      default:
        return const _DocumentPreviewData.unsupported(
          message: 'This document type is not supported for in-app preview.',
        );
    }
  }

  /// Returns a normalized extension without dots, query params, or fragments.
  String _extractExtension(String value) {
    final Uri? uri = Uri.tryParse(value);
    final String normalizedPath = (uri?.path ?? value)
        .split('?')
        .first
        .split('#')
        .first;

    if (!normalizedPath.contains('.')) {
      return '';
    }

    return normalizedPath.split('.').last.toLowerCase();
  }

  /// Downloads the currently previewed document using the shared download service.
  Future<void> _onDownloadTap() async {
    try {
      ToastMessage.show(msg: 'Downloading...');
      final FileDownloadResult result = await FileDownloadService()
          .downloadFile(
            FileDownloadRequest(
              fileUrl: widget.documentUrl,
              fileTitle: widget.title,
              fallbackFileName: 'attachment',
            ),
          );
      Log.info('Attachment downloaded to ${result.localFile.path}');
      ToastMessage.show(msg: 'Saved to: ${result.localFile.path}');
    } catch (error, stackTrace) {
      Log.error(
        'Failed to download document attachment: ${widget.title}',
        error,
        stackTrace,
      );
      final String message = error is FileDownloadException
          ? error.message
          : 'Download failed. Please try again.';
      ToastMessage.show(msg: message);
    }
  }

  /// Builds the dialog content for loading, error, or rendered preview states.
  Widget _buildPreviewBody(AsyncSnapshot<_DocumentPreviewData> snapshot) {
    if (snapshot.connectionState != ConnectionState.done) {
      return const Center(
        child: CircularProgressIndicator(color: ThemeManager.primaryColor),
      );
    }

    if (snapshot.hasError) {
      return const Center(
        child: AppText(
          text: 'Unable to load document.',
          color: ThemeManager.grey600,
        ),
      );
    }

    final _DocumentPreviewData preview =
        snapshot.data ??
        const _DocumentPreviewData.unsupported(
          message: 'Unable to load document.',
        );

    if (preview.file != null) {
      return PDFView(
        filePath: preview.file!.path,
        enableSwipe: true,
        swipeHorizontal: false,
        autoSpacing: true,
        pageFling: true,
        fitPolicy: FitPolicy.BOTH,
      );
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: AppText(
        text: preview.text,
        color: ThemeManager.blackColor,
        overflow: TextOverflow.visible,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      elevation: 0,
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Spacer(),
                    InkWell(
                      onTap: () => Navigator.of(context).pop(),
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: ThemeManager.blackColor.withValues(alpha: 0.4),
                          shape: BoxShape.circle,
                        ),
                        child: SvgImage(
                          imagePath: Assets.images.svgIcons.crossIcon,
                          color: ThemeManager.whiteColor,
                        ),
                      ),
                    ),
                  ],
                ),
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxHeight: 420),
                    child: Stack(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: ThemeManager.whiteColor,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: ThemeManager.gray100,
                              width: 2.23,
                            ),
                          ),
                          child: FutureBuilder<_DocumentPreviewData>(
                            future: _previewFuture,
                            builder: (context, snapshot) =>
                                _buildPreviewBody(snapshot),
                          ),
                        ),
                        Align(
                          alignment: Alignment.bottomRight,
                          child: InkWell(
                            onTap: _onDownloadTap,
                            borderRadius: BorderRadius.circular(999),
                            child: Container(
                              padding: const EdgeInsets.all(8),
                              margin: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 10,
                              ),
                              decoration: BoxDecoration(
                                color: ThemeManager.blackColor.withValues(
                                  alpha: 0.4,
                                ),
                                shape: BoxShape.circle,
                              ),
                              child: SvgImage(
                                imagePath: Assets.images.svgIcons.downloadIcon,
                                color: ThemeManager.whiteColor,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: responsiveHeight(16)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DocumentPreviewData {
  final File? file;
  final String text;

  const _DocumentPreviewData._({this.file, required this.text});

  const _DocumentPreviewData.pdf({required File file})
    : this._(file: file, text: '');

  const _DocumentPreviewData.text({required String text}) : this._(text: text);

  const _DocumentPreviewData.unsupported({required String message})
    : this._(text: message);
}
