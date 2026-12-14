part of 'start_novel_bloc.dart';

abstract class StartNovelEvent {
  const StartNovelEvent();
}

class StartNovelShownEvent extends StartNovelEvent {
  final int id;
  const StartNovelShownEvent(this.id);
}

class StartNovelCreateSessionEvent extends StartNovelEvent {
  final int id;

  const StartNovelCreateSessionEvent(this.id);
}

class DeleteNovelSessionEvent extends StartNovelEvent {
  final int id;
  const DeleteNovelSessionEvent(this.id);
}

class ChangeUserCardNovelSessionEvent extends StartNovelEvent {
  final UserCard userCard;
  const ChangeUserCardNovelSessionEvent(this.userCard);
}
