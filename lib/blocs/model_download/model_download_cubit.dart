import 'dart:async';
import 'dart:io';
import 'dart:isolate';
import 'dart:typed_data';

import 'package:den_ai/application/l10n.dart';
import 'package:den_ai/blocs/notify/notify_bloc.dart';
import 'package:den_ai/common/stt_assets.dart';
import 'package:den_ai/consts/consts.dart';
import 'package:den_ai/repositories/provider/interceptor.dart';
import 'package:den_ai/tools/archive_tool.dart';
import 'package:den_ai/tools/download_tool.dart';
import 'package:den_ai/tools/file_tool.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'model_download_state.dart';

class ModelDownloadCubit extends Cubit<ModelDownloadState> {
  final DownloadTool _download;
  final NotifyBloc _notify;

  ModelDownloadCubit(this._download, this._notify)
    : super(ModelDownloadLoadingState(DownloadStage.idle));

  Future<void> load(String successMessage) async {
    final currentState = state as ModelDownloadLoadingState;
    if (currentState.inProgress) return;
    try {
      await _load(FileModelType.tts);
      await _load(FileModelType.stt);
      emit(ModelDownloadLoadingState(DownloadStage.completed));
      _notify.add(NotifyInfoEvent(message: successMessage));
      emit(ModelDownloadLoadingState(DownloadStage.idle));
    } catch (e) {
      _notify.add(ErrorOccurredEvent(type: ErrType.loadModel));
      emit(ModelDownloadLoadingState(DownloadStage.error));
    }
  }

  Future<void> _load(FileModelType type) async {
    if (type != FileModelType.tts && type != FileModelType.stt) {
      throw AppException('Unsupported model type.');
    }

    emit(ModelDownloadLoadingState(DownloadStage.downloading, type: type, progress: 0));
    final tempPath = type == FileModelType.tts
        ? FileTool.ttsArchivePathTmp
        : FileTool.sttArchivePathTmp;
    String tempVadPath = FileTool.sttVadPathTmp;
    try {
      final tempPath = type == FileModelType.tts
          ? FileTool.ttsArchivePathTmp
          : FileTool.sttArchivePathTmp;
      final url = type == FileModelType.tts ? Consts.ttsArchiveUrl : Consts.sttArchiveUrl;

      var lastUpdateProgress = DateTime.now();
      final archiveFile = await _download.download(
        url,
        tempPath,
        onDownloadProgress: (progress) {
          final now = DateTime.now();
          if (now.difference(lastUpdateProgress).inMilliseconds > 500) {
            emit(ModelDownloadLoadingState(DownloadStage.downloading, type: type, progress: progress));
            lastUpdateProgress = now;
          }
        },
      );
      emit(ModelDownloadLoadingState(DownloadStage.extracting, type: type, progress: 1));
      final files = await _extractArchive(archiveFile);
      File? vad;
      if (type == FileModelType.stt) {
        vad = await _download.download(Consts.vadUrl, tempVadPath);
        files[STTAssets.vad] = await vad.readAsBytes();
      }
      await FileTool.saveModels(files, type);
    } catch (_) {
      rethrow;
    } finally {
      try {
        var tempFile = File(tempPath);
        if (await tempFile.exists()) {
          await tempFile.delete();
        }
        tempFile = File(tempVadPath);
        if (await tempFile.exists()) {
          await tempFile.delete();
        }
      } catch (_) {}
    }
  }

  Future<Map<String, Uint8List>> _extractArchive(File archiveFile) {
    return Isolate.run(() => ArchiveTool.extractModelArchive(archiveFile));
  }
}
