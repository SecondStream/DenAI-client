part of 'novel_list_bloc.dart';

abstract class NovelListState {}

class NovelListInitialState extends NovelListState {}

class NovelListLoadingState extends NovelListState {}

class NovelListLoadedState extends NovelListState {
  final List<NovelPreview> novels;
  NovelListLoadedState(this.novels);
}

class NovelListErrorState extends NovelListState {
  final ErrType errType;
  final Object error;

  NovelListErrorState(this.errType, this.error);
}
