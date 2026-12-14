import 'package:den_ai/models/novel.dart';
import 'package:den_ai/models/user_card.dart';
import 'package:den_ai/repositories/database.dart';
import 'package:drift/drift.dart';

import 'novel_location.dart';

class NovelSession extends NovelSessionPreview {
  final Novel novel;
  final UserCard? userCard;

  NovelSession._({
    required super.id,
    required super.title,
    required super.currentLocationId,
    required super.createdAt,
    required this.novel,
    required this.userCard,
  });

  factory NovelSession.fromDb(NovelSessionData data, {required Novel novel, UserCard? userCard}) {
    return NovelSession._(
      id: data.id,
      title: data.title,
      currentLocationId: data.currentLocationId,
      createdAt: data.createdAt,
      novel: novel,
      userCard: userCard,
    );
  }
}

class NovelSessionPreview {
  final int id;
  final String title;
  final int? currentLocationId;
  final DateTime createdAt;

  NovelSessionPreview({
    required this.id,
    required this.title,
    required this.currentLocationId,
    required this.createdAt,
  });

  factory NovelSessionPreview.fromDb(NovelSessionData data) {
    return NovelSessionPreview(
      id: data.id,
      title: data.title,
      currentLocationId: data.currentLocationId,
      createdAt: data.createdAt,
    );
  }
}

@DataClassName('NovelSessionData')
class NovelSessions extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get novelId => integer().references(Novels, #id, onDelete: KeyAction.cascade)();
  TextColumn get title => text().withDefault(const Constant(''))();
  IntColumn get userCardId =>
      integer().nullable().references(UserCards, #id, onDelete: KeyAction.setNull)();
  IntColumn get currentLocationId =>
      integer().nullable().references(NovelLocations, #id, onDelete: KeyAction.setNull)();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}
