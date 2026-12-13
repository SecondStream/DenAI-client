part of 'novel_location_list_bloc.dart';

abstract class NovelLocationListState {}

class NovelLocationListInitialState extends NovelLocationListState {}

class NovelLocationListLoadingState extends NovelLocationListState {}

class NovelLocationListLoadedState extends NovelLocationListState {
  final List<NovelLocation> locations;
  NovelLocationListLoadedState(this.locations);
}
