import 'package:den_ai/repositories/database.dart';
import 'package:drift/drift.dart';

import 'char.dart';
import 'novel.dart';
import 'persona.dart';

class NovelLocation extends PlacedPersona {
  final int id;
  final int novelId;
  final String title;
  final String greeting;
  final String description;
  final String scenario;
  final String hiddenPrompt;
  final String instructions;
  final bool isPublic;
  final String publicKnowledge;
  final bool isInitial;
  final CharPreview? character;
  final bool isSocial;

  NovelLocation._({
    required this.id,
    required this.novelId,
    required this.title,
    required super.avatar,
    required super.crop,
    required super.background,
    required this.greeting,
    required this.description,
    required this.scenario,
    required this.hiddenPrompt,
    required this.instructions,
    required this.isPublic,
    required this.publicKnowledge,
    required this.isInitial,
    required this.character,
    required this.isSocial,
  });

  factory NovelLocation.fromDb(NovelLocationData data, {required CharPreview? character}) {
    return NovelLocation._(
      id: data.id,
      novelId: data.novelId,
      title: data.title,
      avatar: data.avatar,
      crop: data.crop,
      background: data.background,
      greeting: data.greeting,
      description: data.description,
      scenario: data.scenario,
      hiddenPrompt: data.hiddenPrompt,
      instructions: data.instructions,
      isPublic: data.isPublic,
      publicKnowledge: data.publicKnowledge,
      isInitial: data.isInitial,
      isSocial: data.isSocial,
      character: character,
    );
  }
}

@DataClassName('NovelLocationData')
class NovelLocations extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get novelId => integer().references(Novels, #id, onDelete: KeyAction.cascade)();
  TextColumn get title => text().withDefault(const Constant(''))();
  TextColumn get avatar => text().nullable()();
  TextColumn get crop => text().nullable()();
  TextColumn get background => text().nullable()();
  TextColumn get greeting => text().withDefault(const Constant(''))();
  TextColumn get description => text().withDefault(const Constant(''))();
  TextColumn get scenario => text().withDefault(const Constant(''))();
  TextColumn get hiddenPrompt => text().withDefault(const Constant(''))();
  TextColumn get instructions => text().withDefault(const Constant(''))();
  BoolColumn get isPublic => boolean().withDefault(const Constant(true))();
  TextColumn get publicKnowledge => text().withDefault(const Constant(''))();
  BoolColumn get isInitial => boolean().withDefault(const Constant(false))();
  BoolColumn get isSocial => boolean().withDefault(const Constant(false))();
  IntColumn get parentId =>
      integer().nullable().references(NovelLocations, #id, onDelete: KeyAction.setNull)();
  IntColumn get characterId =>
      integer().nullable().references(Chars, #id, onDelete: KeyAction.setNull)();
}
