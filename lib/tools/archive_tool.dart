import 'dart:io';
import 'dart:typed_data';
import 'package:den_ai/application/logger.dart';
import 'package:archive/archive_io.dart';

class ArchiveTool {
  static Future<Map<String, Uint8List>> extractModelArchive(File archiveFile) async {
    final result = <String, Uint8List>{};
    try {
      final bz2Bytes = await archiveFile.readAsBytes();
      final tarBytes = BZip2Decoder().decodeBytes(bz2Bytes);
      final archive = TarDecoder().decodeBytes(tarBytes);
      for (final file in archive) {
        if (file.isFile) {
          // final name = file.name;
          // if (name.endsWith('.wav')) continue;
          result[file.name] = file.content;
        }
      }
    } catch (e, st) {
      AppLogger.error('Extract ${archiveFile.path}', error: e, stackTrace: st);
      rethrow;
    }

    return result;
  }
}
