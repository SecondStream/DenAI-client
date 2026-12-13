part of 'novel_location_list_bloc.dart';

abstract class NovelLocationListEvent {}

class LoadNovelLocationListEvent extends NovelLocationListEvent {
  final int novelId;

  LoadNovelLocationListEvent(this.novelId);
}
