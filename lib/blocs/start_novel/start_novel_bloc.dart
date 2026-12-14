import 'dart:async';
import 'dart:io' as start_novel;
import 'package:den_ai/application/env.dart';
import 'package:den_ai/application/logger.dart';
import 'package:den_ai/blocs/notify/notify_bloc.dart';
import 'package:den_ai/managers/lore_vector_storage.dart';
import 'package:den_ai/repositories/novel_repository.dart';
import 'package:den_ai/repositories/user_cards_repository.dart';
import 'package:den_ai/tools/file_tool.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:den_ai/application/l10n.dart';
import 'package:den_ai/models/models.dart';

part 'start_novel_event.dart';
part 'start_novel_state.dart';

class StartNovelBloc extends Bloc<StartNovelEvent, StartNovelState> {
  final NovelRepository _repository;
  final NotifyBloc _notification;
  final UserCardsRepository _userCardsRepository;
  final LoreVectorStorage _vectorStorage;

  StartNovelBloc(
    this._repository,
    this._userCardsRepository,
    this._notification,
    this._vectorStorage,
  ) : super(NovelFormInitialState()) {
    on<StartNovelShownEvent>(_onShown);
    on<StartNovelCreateSessionEvent>(_onCreateSession);
    on<DeleteNovelSessionEvent>(_onDeleteNovelSession);
    on<ChangeUserCardNovelSessionEvent>(_onChangeUserCard);
  }

  void _onShown(StartNovelShownEvent event, Emitter<StartNovelState> emit) async {
    emit(StartNovelLoadingState());
    try {
      final novel = await _repository.getNovelById(event.id);
      if (novel == null) throw Exception('Novel not found');

      final userCards = await _userCardsRepository.getUserCards();
      final defaultCard = await _userCardsRepository.getDefaultUserCard();
      final sessions = await _repository.getAllSessions(novel.id);
      emit(
        StartNovelLoadSuccessState(
          novel: novel,
          allUserCards: userCards,
          userCard: defaultCard,
          allSessions: sessions,
        ),
      );
    } catch (e, st) {
      _notification.add(ErrorOccurredEvent(type: ErrType.load, error: e, stackTrace: st));
      emit(StartNovelErrorState(ErrType.load, e));
    }
  }

  void _onCreateSession(StartNovelCreateSessionEvent event, Emitter<StartNovelState> emit) async {
    final currentState = state;
    if (currentState is! StartNovelLoadSuccessState) return;

    emit(StartNovelLoadingState());

    try {
      final session = await _repository.startSession(
        novelId: currentState.novel.id,
        title: currentState.novel.title,
        userCardId: currentState.userCard?.id,
      );
      emit(StartNovelCreateSuccessState(session.id));
    } catch (e, st) {
      _notification.add(ErrorOccurredEvent(type: ErrType.create));
      emit(currentState.copyWith());
    }
  }

  void _onDeleteNovelSession(DeleteNovelSessionEvent event, Emitter<StartNovelState> emit) async {
    final currentState = state;
    if (currentState is! StartNovelLoadSuccessState) return;
    emit(StartNovelLoadingState());

    try {
      await _repository.deleteSession(event.id);

      try {
        _vectorStorage.deleteNovelVectors(event.id);
      } catch (e, st) {
        AppLogger.error('Remove novel vectors', error: e, stackTrace: st);
      }

      final newSessions = currentState.allSessions.toList();
      newSessions.removeWhere((e) => e.id == event.id);

      emit(currentState.copyWith(allSessions: newSessions));
    } catch (e, st) {
      _notification.add(ErrorOccurredEvent(type: ErrType.remove, error: e, stackTrace: st));
      emit(currentState.copyWith());
    }
  }

  Future<void> _onChangeUserCard(
    ChangeUserCardNovelSessionEvent event,
    Emitter<StartNovelState> emit,
  ) async {
    final currentState = state;
    if (currentState is! StartNovelLoadSuccessState) return;
    emit(currentState.copyWith(userCard: event.userCard));
  }
}
