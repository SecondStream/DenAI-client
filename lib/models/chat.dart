import 'package:den_ai/models/summary.dart';
import 'package:den_ai/repositories/database.dart' show ChatData;
import 'package:drift/drift.dart';
import 'char.dart';
import 'novel_session_node.dart';
import 'user_card.dart';
import 'message.dart';

class Chat extends ChatPreview {
  final List<Message> messages;
  final List<Summary> summaries;
  final Char char;

  Chat._({
    required super.id,
    required super.title,
    required this.char,
    required super.charPreview,
    required this.messages,
    required this.summaries,
    required super.createdAt,
    super.novelSessionNodeId,
    super.background,
    super.voice,
    super.userCard,
  });

  factory Chat.fromDb(
    ChatData data, {
    required Char char,
    required List<Message> messages,
    UserCard? userCard,
    required List<Summary> summaries,
  }) {
    return Chat._(
      id: data.id,
      title: data.title,
      char: char,
      charPreview: char,
      messages: messages,
      summaries: summaries,
      userCard: userCard,
      background: data.background,
      voice: data.voice,
      createdAt: data.createdAt,
      novelSessionNodeId: data.novelSessionNodeId,
    );
  }
}

class ChatPreview {
  final int id;
  final String title;
  final CharPreview charPreview;
  final String? background;
  final String? voice;
  final UserCard? userCard;
  final DateTime createdAt;
  final int? novelSessionNodeId;

  ChatPreview({
    required this.id,
    required this.title,
    required this.charPreview,
    required this.createdAt,
    this.novelSessionNodeId,
    this.background,
    this.voice,
    this.userCard,
  });

  factory ChatPreview.fromDb(ChatData data, {required CharPreview char, UserCard? userCard}) {
    return ChatPreview(
      id: data.id,
      title: data.title,
      charPreview: char,
      userCard: userCard,
      background: data.background,
      voice: data.voice,
      createdAt: data.createdAt,
      novelSessionNodeId: data.novelSessionNodeId,
    );
  }

  String? getBackground(String baseUrl) =>
      background != null && background!.isNotEmpty ? '$baseUrl/$background' : null;
}

class ChatCard {
  final ChatPreview chat;
  final Message? lastMessage;

  ChatCard({required this.chat, required this.lastMessage});
}

@DataClassName('ChatData')
class Chats extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text().withLength(min: 1, max: 255)();
  DateTimeColumn get createdAt => dateTime()();
  IntColumn get charId => integer().references(Chars, #id, onDelete: KeyAction.cascade)();
  IntColumn get userCardId =>
      integer().nullable().references(UserCards, #id, onDelete: KeyAction.setNull)();

  TextColumn get background => text().nullable()();
  TextColumn get voice => text().nullable()();
  IntColumn get novelSessionNodeId =>
      integer().nullable().references(NovelSessionNodes, #id, onDelete: KeyAction.cascade)();
}
