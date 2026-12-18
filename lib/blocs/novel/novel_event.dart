part of 'novel_bloc.dart';

abstract class NovelEvent {}

class ModelsDownloadedEvent extends NovelEvent {}

class ShownNovelEvent extends NovelEvent {
  final int sessionId;
  final String lang;

  ShownNovelEvent(this.sessionId, this.lang);
}

class RecordedUserMessageEvent extends NovelEvent {
  final Float32List samples;

  RecordedUserMessageEvent({required this.samples});
}

class UpdateCharacterEvent extends NovelEvent {
  final String lang;
  UpdateCharacterEvent(this.lang);
}

class SendUserMessageEvent extends NovelEvent {
  final String text;
  final bool loreActive;
  final String lang;

  SendUserMessageEvent(this.text, this.loreActive, this.lang);
}

class ReceivedAiTokenEvent extends NovelEvent {
  final StreamMessage message;
  ReceivedAiTokenEvent(this.message);
}

class ReceivedAiTokenErrorEvent extends NovelEvent {
  final StreamMessageError error;
  ReceivedAiTokenErrorEvent(this.error);
}

class ChangeUserCardEvent extends NovelEvent {
  final int cardId;
  final String lang;
  ChangeUserCardEvent(this.cardId, this.lang);
}

class ChatChangeVoiceEvent extends NovelEvent {
  final String voice;
  ChatChangeVoiceEvent(this.voice);
}

class ChatTitleChangedEvent extends NovelEvent {
  final String title;
  ChatTitleChangedEvent(this.title);
}

class StartNewChatSessionEvent extends NovelEvent {
  final bool shouldDeleteCurrent;
  final String lang;

  StartNewChatSessionEvent(this.shouldDeleteCurrent, this.lang);
}

class SwitchMessageBranchEvent extends NovelEvent {
  final int messageId;
  final MessageDirection direction;

  SwitchMessageBranchEvent({required this.messageId, required this.direction});
}

class RegenerateLastAiMessageEvent extends NovelEvent {
  final int messageId;
  final bool loreActive;
  final String lang;

  RegenerateLastAiMessageEvent(this.messageId, this.lang, this.loreActive);
}

class EditMessageEvent extends NovelEvent {
  final int messageId;
  final String newContent;
  EditMessageEvent({required this.messageId, required this.newContent});
}

class DeleteMessageEvent extends NovelEvent {
  final int messageId;
  DeleteMessageEvent({required this.messageId});
}

class UpdateChatSummaryEvent extends NovelEvent {
  final String newSummary;
  UpdateChatSummaryEvent({required this.newSummary});
}

class SelectImageEvent extends NovelEvent {
  final File? fileImage;
  SelectImageEvent(this.fileImage);
}

class MoveToLocationEvent extends NovelEvent {
  final int targetLocationId;
  final bool isInviteChar;
  final String lang;
  final String Function({required String user, required String char, required String location})
  getMoveToMessage;

  MoveToLocationEvent({
    required this.targetLocationId,
    required this.isInviteChar,
    required this.lang,
    required this.getMoveToMessage,
  });
}

class ReturnFromGuestLocationEvent extends NovelEvent {
  final String lang;
  final String Function({
    required String user,
    required String char,
    required String guestLocation,
    required String mainLocation,
    required String guestSummary,
  })
  getReturnToMessage;
  final String Function({required String user, required String char, required String location})
  getReturnToMessageEmpty;

  ReturnFromGuestLocationEvent({
    required this.lang,
    required this.getReturnToMessage,
    required this.getReturnToMessageEmpty,
  });
}
