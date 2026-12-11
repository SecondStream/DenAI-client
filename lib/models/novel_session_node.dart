import 'package:den_ai/repositories/database.dart';
import 'package:drift/drift.dart';

import 'chat.dart';
import 'novel_location.dart';
import 'novel_session.dart';

class NovelSessionNode {
  final int id;
  final NovelSession session;
  final NovelLocation location;
  final List<Chat> chats;

  NovelSessionNode._({
    required this.id,
    required this.session,
    required this.location,
    required this.chats,
  });

  factory NovelSessionNode.fromDb(
    NovelSessionNodeData data, {
    required NovelSession session,
    required NovelLocation location,
    List<Chat> chats = const [],
  }) {
    return NovelSessionNode._(id: data.id, session: session, location: location, chats: chats);
  }
}

@DataClassName('NovelSessionNodeData')
class NovelSessionNodes extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get novelSessionId =>
      integer().references(NovelSessions, #id, onDelete: KeyAction.cascade)();
  IntColumn get locationId =>
      integer().references(NovelLocations, #id, onDelete: KeyAction.cascade)();
}
