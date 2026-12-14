part of 'chat_bloc.dart';

abstract class ChatState {}

class ChatInitialState extends ChatState {}

class ChatLoadingState extends ChatState {}

class ChatRecordSuccessState extends ChatState {
  final String text;

  ChatRecordSuccessState({required this.text});
}

class ChatLoadedState extends ChatState {
  final int chatId;
  final Char char;
  final String title;
  final List<MessageView> messages;
  final String? background;
  final UserCard? userCard;
  final List<UserCard> availableCards;
  final String summary;
  final bool isAiTyping;
  final bool isRecognizing;
  final File? selectedImageFile;
  final String? voice;
  final bool soundFeatureAvailable;

  ChatLoadedState({
    required this.chatId,
    required this.title,
    required this.char,
    required this.messages,
    required this.summary,
    this.background,
    this.voice,
    this.userCard,
    required this.availableCards,
    this.selectedImageFile,
    this.isRecognizing = false,
    this.isAiTyping = false,
    this.soundFeatureAvailable = false,
  });

  ChatLoadedState copyWith({
    int? chatId,
    String? title,
    Char? char,
    List<MessageView>? messages,
    String? background,
    String? voice,
    UserCard? userCard,
    String? summary,
    List<UserCard>? availableCards,
    File? selectedImageFile,
    bool? isRecognizing,
    bool? isAiTyping,
    bool isResetImage = false,
    bool? soundFeatureAvailable,
  }) {
    return ChatLoadedState(
      chatId: chatId ?? this.chatId,
      title: title ?? this.title,
      char: char ?? this.char,
      messages: messages ?? this.messages.toList(),
      background: background ?? this.background,
      voice: voice ?? this.voice,
      summary: summary ?? this.summary,
      userCard: userCard ?? this.userCard,
      availableCards: availableCards ?? this.availableCards.toList(),
      selectedImageFile: selectedImageFile ?? (!isResetImage ? this.selectedImageFile : null),
      isRecognizing: isRecognizing ?? this.isRecognizing,
      isAiTyping: isAiTyping ?? this.isAiTyping,
      soundFeatureAvailable: soundFeatureAvailable ?? this.soundFeatureAvailable,
    );
  }
}

class ChatErrorState extends ChatState {
  final ErrType errType;
  final Object error;
  final String? lastUserMessage;

  ChatErrorState(this.errType, this.error, {this.lastUserMessage});
}

class MessageView extends Message {
  final int totalVariants;
  final int currentIndex;

  MessageView({
    required this.totalVariants,
    required this.currentIndex,
    required super.id,
    required super.role,
    required super.content,
    required super.createdAt,
    super.parentId,
    super.imagePath,
    super.modelName = '',
    super.isActive = true,
  });

  factory MessageView.fromMessage(
    Message message,
    String charName,
    String userName,
    int totalVariants,
    int currentIndex,
  ) {
    final content = message.imagePath != null
        ? PromptRenderer.replaceImageDescToMarkdown(message.content, message.imagePath!)
        : message.content;
    return MessageView(
      id: message.id,
      role: message.role,
      content: PromptRenderer.renderMessage(content, charName: charName, userName: userName),
      createdAt: message.createdAt,
      imagePath: message.imagePath,
      modelName: message.modelName,
      parentId: message.parentId,
      isActive: message.isActive,
      totalVariants: totalVariants,
      currentIndex: currentIndex,
    );
  }
}
