import 'package:den_ai/repositories/database.dart';
import 'package:drift/drift.dart';

import 'lorebook.dart';
import 'novel_location.dart';

class Novel {
  final int id;
  final String title;
  final String? avatar;
  final String? crop;
  final String? background;
  final String description;
  final String scenario;
  final String hiddenPrompt;
  final String instructions;
  final List<Lorebook> lorebooks;
  final List<NovelLocation> locations;

  Novel._({
    required this.id,
    required this.title,
    required this.avatar,
    required this.crop,
    required this.background,
    required this.description,
    required this.scenario,
    required this.hiddenPrompt,
    required this.instructions,
    required this.lorebooks,
    required this.locations,
  });

  factory Novel.fromDb(
    NovelData data, {
    List<Lorebook> lorebooks = const [],
    List<NovelLocation> locations = const [],
  }) {
    return Novel._(
      id: data.id,
      title: data.title,
      avatar: data.avatar,
      crop: data.crop,
      background: data.background,
      description: data.description,
      scenario: data.scenario,
      hiddenPrompt: data.hiddenPrompt,
      instructions: data.instructions,
      lorebooks: lorebooks,
      locations: locations,
    );
  }
}

@DataClassName('NovelData')
class Novels extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text().withDefault(const Constant(''))();
  TextColumn get avatar => text().nullable()();
  TextColumn get crop => text().nullable()();
  TextColumn get background => text().nullable()();
  TextColumn get description => text().withDefault(const Constant(''))();
  TextColumn get scenario => text().withDefault(const Constant(''))();
  TextColumn get hiddenPrompt => text().withDefault(const Constant(''))();
  TextColumn get instructions => text().withDefault(const Constant(''))();
}
