import 'dart:typed_data';

import 'package:pawplan/core/enums/enums.dart';

/// Stores either a newly picked local attachment or an existing remote one.
class TeacherAssignmentSelectedFile {
  final String name;
  final int size;
  final String sizeLabel;
  final String contentType;
  final PickedMediaType mediaType;
  final Uint8List? bytes;
  final String? sourcePath;
  final String? fileKey;
  final bool isLocal;

  const TeacherAssignmentSelectedFile._({
    required this.name,
    required this.size,
    required this.sizeLabel,
    required this.contentType,
    required this.mediaType,
    required this.isLocal,
    this.bytes,
    this.sourcePath,
    this.fileKey,
  });

  /// Creates a local attachment selected from device storage.
  const TeacherAssignmentSelectedFile.local({
    required String name,
    required int size,
    required String sizeLabel,
    required Uint8List bytes,
    required String contentType,
    required PickedMediaType mediaType,
    String? sourcePath,
  }) : this._(
         name: name,
         size: size,
         sizeLabel: sizeLabel,
         contentType: contentType,
         mediaType: mediaType,
         isLocal: true,
         bytes: bytes,
         sourcePath: sourcePath,
       );

  /// Creates a remote attachment model for edit mode reuse.
  const TeacherAssignmentSelectedFile.remote({
    required String name,
    required int size,
    required String sizeLabel,
    required String contentType,
    required PickedMediaType mediaType,
    required String fileKey,
    String? sourcePath,
  }) : this._(
         name: name,
         size: size,
         sizeLabel: sizeLabel,
         contentType: contentType,
         mediaType: mediaType,
         isLocal: false,
         fileKey: fileKey,
         sourcePath: sourcePath,
       );
}
