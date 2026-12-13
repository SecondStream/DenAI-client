import 'package:den_ai/blocs/notify/notify_bloc.dart';
import 'package:den_ai/repositories/novel_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:den_ai/application/l10n.dart';
import 'package:den_ai/models/models.dart';

part 'novel_location_list_event.dart';
part 'novel_location_list_state.dart';

class NovelLocationListBloc extends Bloc<NovelLocationListEvent, NovelLocationListState> {
  final NovelRepository _repository;
  final NotifyBloc _notification;

  NovelLocationListBloc(this._repository, this._notification) : super(NovelLocationListInitialState()) {
    on<LoadNovelLocationListEvent>(_onLoadAllLorebooks);
  }

  Future<void> _onLoadAllLorebooks(
    LoadNovelLocationListEvent event,
    Emitter<NovelLocationListState> emit,
  ) async {
    emit(NovelLocationListLoadingState());
    try {
      final list = await _repository.getAllLocations(event.novelId);
      emit(NovelLocationListLoadedState(list));
    } catch (e, st) {
      _notification.add(ErrorOccurredEvent(type: ErrType.load, error: e, stackTrace: st));
      emit(NovelLocationListLoadedState([]));
    }
  }
}
