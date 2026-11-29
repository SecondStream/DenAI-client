part of 'chat_bloc.dart';

abstract class ChatEvent {}

class ModelsDownloadedEvent extends ChatEvent {}

class ShownChatEvent extends ChatEvent {
  final int? chatId;
  final int charId;
  final String lang;

  ShownChatEvent({required this.chatId, required this.charId, required this.lang});
}

class RecordedUserMessageEvent extends ChatEvent {
  final Float32List samples;

  RecordedUserMessageEvent({required this.samples});
}

class UpdateCharacterEvent extends ChatEvent {
  final String lang;
  UpdateCharacterEvent(this.lang);
}

class SendUserMessageEvent extends ChatEvent {
  final String text;
  final bool loreActive;
  final String lang;

  SendUserMessageEvent(this.text, this.loreActive, this.lang);
}

class ReceivedAiTokenEvent extends ChatEvent {
  final StreamMessage message;
  ReceivedAiTokenEvent(this.message);
}

class ReceivedAiTokenErrorEvent extends ChatEvent {
  final StreamMessageError error;
  ReceivedAiTokenErrorEvent(this.error);
}

class RequestUserCardsForDialogEvent extends ChatEvent {
  RequestUserCardsForDialogEvent();
}

class ChangeUserCardEvent extends ChatEvent {
  final int cardId;
  final String lang;
  ChangeUserCardEvent(this.cardId, this.lang);
}

class ChatChangeVoiceEvent extends ChatEvent {
  final String voice;
  ChatChangeVoiceEvent(this.voice);
}

class ChatTitleChangedEvent extends ChatEvent {
  final String title;
  ChatTitleChangedEvent(this.title);
}

class StartNewChatSessionEvent extends ChatEvent {
  final bool shouldDeleteCurrent;
  final String lang;

  StartNewChatSessionEvent(this.shouldDeleteCurrent, this.lang);
}

class SwitchMessageBranchEvent extends ChatEvent {
  final int messageId;
  final MessageDirection direction;

  SwitchMessageBranchEvent({required this.messageId, required this.direction});
}

class RegenerateLastAiMessageEvent extends ChatEvent {
  final int messageId;
  final bool loreActive;
  final String lang;

  RegenerateLastAiMessageEvent(this.messageId, this.lang, this.loreActive);
}

class EditMessageEvent extends ChatEvent {
  final int messageId;
  final String newContent;
  EditMessageEvent({required this.messageId, required this.newContent});
}

class DeleteMessageEvent extends ChatEvent {
  final int messageId;
  DeleteMessageEvent({required this.messageId});
}

class UpdateChatSummaryEvent extends ChatEvent {
  final String newSummary;
  UpdateChatSummaryEvent({required this.newSummary});
}

class SelectImageEvent extends ChatEvent {
  final File? fileImage;
  SelectImageEvent(this.fileImage);
}
