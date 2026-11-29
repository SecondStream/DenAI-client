part of 'model_download_cubit.dart';

enum DownloadStage { idle, downloading, extracting, completed, error}

sealed class ModelDownloadState {}

class ModelDownloadLoadingState extends ModelDownloadState {
  final DownloadStage stage;
  final FileModelType? type;
  final double progress;

  bool get inProgress => stage == DownloadStage.downloading || stage == DownloadStage.extracting;

  ModelDownloadLoadingState(this.stage, {this.type, this.progress = 0});
}
