import 'package:den_ai/models/char.dart';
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
    required super.invitedCharId,
    required super.title,
    required super.rumors,
    required super.currentLocationId,
    required super.locationEnterAt,
    required super.createdAt,
    required this.novel,
    required this.userCard,
  });

  factory NovelSession.fromDb(NovelSessionData data, {required Novel novel, UserCard? userCard}) {
    return NovelSession._(
      id: data.id,
      invitedCharId: data.invitedCharId,
      title: data.title,
      rumors: data.rumors,
      currentLocationId: data.currentLocationId,
      locationEnterAt: data.locationEnterAt,
      createdAt: data.createdAt,
      novel: novel,
      userCard: userCard,
    );
  }

  @override
  NovelSession copyWith({
    String? rumors,
    int? currentLocationId,
    int? invitedCharId,
    DateTime? locationEnterAt,
  }) {
    return NovelSession._(
      id: id,
      title: title,
      rumors: rumors ?? this.rumors,
      currentLocationId: currentLocationId ?? this.currentLocationId,
      invitedCharId: invitedCharId ?? this.invitedCharId,
      locationEnterAt: locationEnterAt ?? this.locationEnterAt,
      createdAt: createdAt,
      novel: novel,
      userCard: userCard,
    );
  }
}

class NovelSessionPreview {
  final int id;
  final String title;
  final String rumors;
  final int? currentLocationId;
  final int? invitedCharId;
  final DateTime? locationEnterAt;
  final DateTime createdAt;

  NovelSessionPreview({
    required this.id,
    required this.title,
    required this.rumors,
    required this.currentLocationId,
    required this.invitedCharId,
    required this.locationEnterAt,
    required this.createdAt,
  });

  factory NovelSessionPreview.fromDb(NovelSessionData data) {
    return NovelSessionPreview(
      id: data.id,
      title: data.title,
      rumors: data.rumors,
      invitedCharId: data.invitedCharId,
      currentLocationId: data.currentLocationId,
      locationEnterAt: data.locationEnterAt,
      createdAt: data.createdAt,
    );
  }

  NovelSessionPreview copyWith({
    String? rumors,
    int? currentLocationId,
    int? invitedCharId,
    DateTime? locationEnterAt,
  }) {
    return NovelSessionPreview(
      id: id,
      title: title,
      rumors: rumors ?? this.rumors,
      currentLocationId: currentLocationId ?? this.currentLocationId,
      invitedCharId: invitedCharId ?? this.invitedCharId,
      locationEnterAt: locationEnterAt ?? this.locationEnterAt,
      createdAt: createdAt,
    );
  }
}

@DataClassName('NovelSessionData')
class NovelSessions extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get novelId => integer().references(Novels, #id, onDelete: KeyAction.cascade)();
  TextColumn get title => text().withDefault(const Constant(''))();
  TextColumn get rumors => text().withDefault(const Constant(''))();
  IntColumn get userCardId =>
      integer().nullable().references(UserCards, #id, onDelete: KeyAction.setNull)();
  IntColumn get currentLocationId =>
      integer().nullable().references(NovelLocations, #id, onDelete: KeyAction.setNull)();
  IntColumn get invitedCharId =>
      integer().nullable().references(Chars, #id, onDelete: KeyAction.setNull)();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get locationEnterAt => dateTime().nullable()();
}
