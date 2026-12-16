import 'package:den_ai/repositories/database.dart';
import 'package:drift/drift.dart';

import 'novel_location.dart';
import 'novel_session.dart';

class NovelSessionNode extends NovelSessionNodePreview {
  final NovelSession session;
  final NovelLocation location;

  NovelSessionNode._({required super.id, required this.session, required this.location});

  factory NovelSessionNode.fromDb(
    NovelSessionNodeData data, {
    required NovelSession session,
    required NovelLocation location,
  }) {
    return NovelSessionNode._(id: data.id, session: session, location: location);
  }
}

class NovelSessionNodePreview {
  final int id;

  NovelSessionNodePreview({required this.id});

  factory NovelSessionNodePreview.fromDb(NovelSessionNodeData data) {
    return NovelSessionNodePreview(id: data.id);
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
