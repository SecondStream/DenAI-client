part of 'start_novel_bloc.dart';

abstract class StartNovelState {}

class NovelFormInitialState extends StartNovelState {}

class StartNovelLoadingState extends StartNovelState {}

class StartNovelLoadSuccessState extends StartNovelState {
  final Novel novel;
  final List<UserCard> allUserCards;
  final UserCard? userCard;
  final List<NovelSessionPreview> allSessions;

  StartNovelLoadSuccessState({
    required this.novel,
    required this.allUserCards,
    this.userCard,
    required this.allSessions,
  });

  StartNovelLoadSuccessState copyWith({
    UserCard? userCard,
    List<NovelSessionPreview>? allSessions,
  }) {
    return StartNovelLoadSuccessState(
      novel: novel,
      allUserCards: allUserCards.toList(),
      userCard: userCard ?? this.userCard,
      allSessions: allSessions ?? this.allSessions.toList(),
    );
  }
}

class StartNovelErrorState extends StartNovelState {
  final ErrType errType;
  final Object error;

  StartNovelErrorState(this.errType, this.error);
}

class StartNovelCreateSuccessState extends StartNovelState {
  final int id;

  StartNovelCreateSuccessState(this.id);
}
