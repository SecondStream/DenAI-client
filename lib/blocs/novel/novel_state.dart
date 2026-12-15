part of 'novel_bloc.dart';

abstract class NovelState {}

class NovelInitialState extends NovelState {}

class NovelLoadingState extends NovelState {}

class ChatRecordSuccessState extends NovelState {
  final String text;

  ChatRecordSuccessState({required this.text});
}

class NovelLoadSuccessState extends NovelState {
  final NovelSessionNode sessionNode;

  NovelLoadSuccessState({required this.sessionNode});

  NovelLoadSuccessState copyWith({NovelSessionNode? sessionNode}) {
    return NovelLoadSuccessState(sessionNode: sessionNode ?? this.sessionNode);
  }
}

class NovelErrorState extends NovelState {
  final ErrType errType;
  final Object error;
  final String? lastUserMessage;

  NovelErrorState(this.errType, this.error, {this.lastUserMessage});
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
