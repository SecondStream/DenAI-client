import 'dart:io';

import 'package:den_ai/application/logger.dart';
import 'package:dio/dio.dart';

class DownloadTool {
  final Dio _dio;

  DownloadTool(this._dio);

  Future<File> download(
    String url,
    String path, {
    void Function(double progress)? onDownloadProgress,
  }) async {
    try {
      await _dio.download(
        url,
        path,
        onReceiveProgress: (received, total) {
          if (total > 0) onDownloadProgress?.call(received / total);
        },
      );
    } catch (e, st) {
      AppLogger.error('Download $url', error: e, stackTrace: st);
      rethrow;
    }

    return File(path);
  }
}
