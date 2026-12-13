import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';

/// Cross-platform helper returning a [MultipartFile] from PDF/Image selection (`<= 5MB`).
Future<({MultipartFile file, String filename})?> pickDocumentMultipart() async {
  final result = await FilePicker.platform.pickFiles(
    type: FileType.custom,
    allowedExtensions: const ['pdf', 'jpg', 'jpeg', 'png', 'webp'],
    withData: kIsWeb,
  );
  if (result == null || result.files.isEmpty) return null;
  final f = result.files.first;
  if (kIsWeb || f.path == null) {
    final bytes = f.bytes;
    if (bytes == null) return null;
    return (
      file: MultipartFile.fromBytes(bytes, filename: f.name),
      filename: f.name,
    );
  }
  return (
    file: await MultipartFile.fromFile(f.path!, filename: f.name),
    filename: f.name,
  );
}
