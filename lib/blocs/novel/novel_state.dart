part of 'novel_bloc.dart';

abstract class NovelState {}

class NovelInitialState extends NovelState {}

class NovelLoadingState extends NovelState {}

class ChatRecordSuccessState extends NovelState {
  final String text;

  ChatRecordSuccessState({required this.text});
}

class NovelLoadSuccessState extends NovelState {
  final int sessionId;
  final int? chatId;
  final CharPreview? char;
  final UserCard? userCard;
  final List<MessageView> messages;
  final NovelLocation location;
  final List<NovelLocation> allLocations;
  final bool isAiTyping;
  final int? targetLocationId;
  final String? voice;
  final bool soundFeatureAvailable;
  final File? selectedImageFile;
  final DateTime? lockMessageDate;

  bool get isWithInvitedChar =>
      char != null && char!.type != CharType.novelNarrator && location.character?.id != char!.id;

  NovelLoadSuccessState({
    required this.sessionId,
    required this.chatId,
    required this.char,
    required this.userCard,
    required this.messages,
    required this.location,
    required this.allLocations,
    required this.voice,
    required this.soundFeatureAvailable,
    required this.isAiTyping,
    required this.lockMessageDate,
    required this.targetLocationId,
    this.selectedImageFile,
  });

  NovelLoadSuccessState copyWith({
    int? sessionId,
    int? chatId,
    CharPreview? char,
    UserCard? userCard,
    List<MessageView>? messages,
    NovelLocation? location,
    List<NovelLocation>? allLocations,
    bool? isAiTyping,
    int? targetLocationId,
    String? voice,
    bool? soundFeatureAvailable,
    File? selectedImageFile,
    DateTime? lockMessageDate,
    bool isResetImage = false,
  }) {
    return NovelLoadSuccessState(
      sessionId: sessionId ?? this.sessionId,
      chatId: chatId ?? this.chatId,
      char: char ?? this.char,
      userCard: userCard ?? this.userCard,
      location: location ?? this.location,
      messages: messages ?? this.messages.toList(),
      allLocations: allLocations ?? this.allLocations.toList(),
      voice: voice ?? this.voice,
      soundFeatureAvailable: soundFeatureAvailable ?? this.soundFeatureAvailable,
      selectedImageFile: selectedImageFile ?? (!isResetImage ? this.selectedImageFile : null),
      isAiTyping: isAiTyping ?? this.isAiTyping,
      targetLocationId: targetLocationId ?? this.targetLocationId,
      lockMessageDate: lockMessageDate ?? this.lockMessageDate,
    );
  }
}

class NovelErrorState extends NovelState {
  final ErrType errType;
  final Object error;
  final String? lastUserMessage;

  NovelErrorState(this.errType, this.error, {this.lastUserMessage});
}
