part of 'novel_bloc.dart';

abstract class NovelState {}

class NovelInitialState extends NovelState {}

class NovelLoadingState extends NovelState {}

class ChatRecordSuccessState extends NovelState {
  final String text;

  ChatRecordSuccessState({required this.text});
}

class NovelLoadSuccessState extends NovelState {
  final int? chatId;
  final CharPreview? char;
  final List<MessageView> messages;
  final NovelLocation location;
  final List<NovelLocation> allLocations;
  final bool isAiTyping;
  final String? voice;
  final bool soundFeatureAvailable;

  NovelLoadSuccessState({
    required this.chatId,
    required this.char,
    required this.messages,
    required this.location,
    required this.allLocations,
    required this.voice,
    required this.soundFeatureAvailable,
    required this.isAiTyping,
  });

  NovelLoadSuccessState copyWith({
    int? chatId,
    CharPreview? char,
    List<MessageView>? messages,
    NovelLocation? location,
    List<NovelLocation>? allLocations,
    bool? isAiTyping,
    String? voice,
    bool? soundFeatureAvailable,
  }) {
    return NovelLoadSuccessState(
      chatId: chatId ?? this.chatId,
      char: char ?? this.char,
      location: location ?? this.location,
      messages: messages ?? this.messages.toList(),
      allLocations: allLocations ?? this.allLocations.toList(),
      voice: voice ?? this.voice,
      soundFeatureAvailable: soundFeatureAvailable ?? this.soundFeatureAvailable,
      isAiTyping: isAiTyping ?? this.isAiTyping,
    );
  }
}

class NovelErrorState extends NovelState {
  final ErrType errType;
  final Object error;
  final String? lastUserMessage;

  NovelErrorState(this.errType, this.error, {this.lastUserMessage});
}
