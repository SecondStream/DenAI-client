import 'package:den_ai/blocs/notify/notify_bloc.dart';
import 'package:den_ai/repositories/novel_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:den_ai/application/l10n.dart';
import 'package:den_ai/models/models.dart';

part 'novel_list_event.dart';
part 'novel_list_state.dart';

class NovelListBloc extends Bloc<NovelListEvent, NovelListState> {
  final NovelRepository _repository;
  final NotifyBloc _notification;

  NovelListBloc(this._repository, this._notification) : super(NovelListInitialState()) {
    on<LoadNovelListEvent>(_onLoadAllLorebooks);
  }

  Future<void> _onLoadAllLorebooks(
    LoadNovelListEvent event,
    Emitter<NovelListState> emit,
  ) async {
    emit(NovelListLoadingState());
    try {
      final list = await _repository.getAllNovels();
      emit(NovelListLoadedState(list));
    } catch (e, st) {
      _notification.add(ErrorOccurredEvent(type: ErrType.load, error: e, stackTrace: st));
      emit(NovelListLoadedState([]));
    }
  }
}
