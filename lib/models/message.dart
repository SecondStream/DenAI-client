import 'package:den_ai/models/chat.dart';
import 'package:den_ai/repositories/database.dart' show MessageData;
import 'package:den_ai/tools/prompt_renderer.dart';
import 'package:drift/drift.dart';

enum MessageRole { assistant, user, application }

enum MessageDirection { left, right }

class Message {
  final int id;
  final MessageRole role;
  final String content;
  final DateTime createdAt;
  final String? imagePath;
  final String modelName;
  final int? parentId;
  final bool isActive;
  final String? extra;

  Message({
    required this.id,
    required this.role,
    required this.content,
    required this.createdAt,
    this.extra,
    this.parentId,
    this.imagePath,
    this.modelName = '',
    this.isActive = true,
  });

  factory Message.fromDb(MessageData data) {
    return Message(
      id: data.id,
      role: data.role,
      content: data.content,
      createdAt: data.createdAt,
      imagePath: data.imagePath,
      modelName: data.modelName,
      parentId: data.parentId,
      isActive: data.isActive,
      extra: data.extra,
    );
  }

  Message copyWith({String? content, String? modelName}) {
    return Message(
      id: id,
      role: role,
      content: content ?? this.content,
      createdAt: createdAt,
      imagePath: imagePath,
      modelName: modelName ?? this.modelName,
      parentId: parentId,
      isActive: isActive,
      extra: extra,
    );
  }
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
    super.extra,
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
      extra: message.extra,
    );
  }
}

@DataClassName('MessageData')
class Messages extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get chatId => integer().references(Chats, #id, onDelete: KeyAction.cascade)();
  TextColumn get role => textEnum<MessageRole>()();
  TextColumn get content => text()();
  DateTimeColumn get createdAt => dateTime()();
  IntColumn get parentId => integer().nullable()();
  TextColumn get imagePath => text().nullable()();
  TextColumn get modelName => text().withDefault(const Constant(''))();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  TextColumn get extra => text().nullable()();
}
