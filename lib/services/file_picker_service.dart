import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:txt_docx/txt_docx.dart';

/// Thrown when file loading/saving fails for a user-actionable reason.
class FileHandlingException implements Exception {
  final String message;
  const FileHandlingException(this.message);
  @override
  String toString() => 'FileHandlingException: $message';
}

/// Result of a save operation.
enum SaveOutcome { saved, cancelled, error }

class FilePickerService {
  static Future<String> loadFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      dialogTitle: "OPEN FILE",
      lockParentWindow: true,
      allowedExtensions: ['txt', 'docx'],
    );

    if (result != null) {
      return await loadFileContent(result.files.single.path!);
    } else {
      return ""; // User cancelled
    }
  }

  static Future<String> loadFileContent(String filePath) async {
    final String extension = filePath.split('.').last.toLowerCase();

    try {
      if (extension == 'txt') {
        return await File(filePath).readAsString();
      } else if (extension == 'docx') {
        final lines = await const DocxDecoder().stream(filePath).toList();
        return lines.join('\n');
      } else if (extension == 'doc') {
        throw const FileHandlingException(
            'Legacy .doc format is not supported. Please use .txt or .docx.');
      } else {
        throw FileHandlingException('Unsupported file type: $extension');
      }
    } on FileHandlingException {
      rethrow;
    } catch (e) {
      throw FileHandlingException('Error reading file: $e');
    }
  }

  static Future<SaveOutcome> saveFile(String content) async {
    String? path = await FilePicker.platform.saveFile(
      dialogTitle: 'Please select an output file:',
      fileName: 'output',
      allowedExtensions: ['txt', 'docx'],
      lockParentWindow: true,
      type: FileType.custom,
    );

    if (path == null) {
      return SaveOutcome.cancelled;
    }

    try {
      if (path.endsWith('.docx')) {
        final bytes = await _encodeDocx(content);
        await File(path).writeAsBytes(bytes);
      } else {
        // Default to .txt for any non-.docx extension
        await File(path).writeAsString(content);
      }
      return SaveOutcome.saved;
    } on FileHandlingException {
      rethrow;
    } catch (e) {
      throw FileHandlingException('Error saving file: $e');
    }
  }

  static Future<Uint8List> _encodeDocx(String content) async {
    final stream = Stream.fromIterable([content]).transform(const DocxEncoder());
    final List<int> bytes = [];
    await for (final chunk in stream) {
      bytes.addAll(chunk);
    }
    return Uint8List.fromList(bytes);
  }
}
