import 'package:den_ai/models/char_media.dart';
import 'package:den_ai/models/persona.dart';
import 'package:den_ai/repositories/database.dart' show CharData;
import 'package:drift/drift.dart';
import 'lorebook.dart';

enum CharType { user, system, novelNarrator }

class Char extends CharPreview {
  final List<Lorebook> lorebooks;
  final List<CharMedia> sprites;

  Char({
    required super.id,
    required super.name,
    super.avatar,
    super.crop,
    super.background,
    super.title = "",
    super.appearance = "",
    super.personality = "",
    super.scenario = "",
    super.greeting = "",
    super.prompt = "",
    super.notes = "",
    super.hiddenPrompt = "",
    required super.type,
    required this.lorebooks,
    required this.sprites,
  });

  factory Char.fromDb(
    CharData data, {
    required List<Lorebook> lorebooks,
    required List<CharMedia> sprites,
  }) {
    return Char(
      id: data.id,
      name: data.name,
      title: data.title,
      avatar: data.avatar,
      crop: data.crop,
      background: data.background,
      appearance: data.appearance,
      personality: data.personality,
      scenario: data.scenario,
      greeting: data.greeting,
      prompt: data.prompt,
      notes: data.notes,
      hiddenPrompt: data.hiddenPrompt,
      type: data.type,
      lorebooks: lorebooks,
      sprites: sprites,
    );
  }

  factory Char.fromPreview(
      CharPreview preview, {
        required List<Lorebook> lorebooks,
        required List<CharMedia> sprites,
      }) {
    return Char(
      id: preview.id,
      name: preview.name,
      title: preview.title,
      avatar: preview.avatar,
      crop: preview.crop,
      background: preview.background,
      appearance: preview.appearance,
      personality: preview.personality,
      scenario: preview.scenario,
      greeting: preview.greeting,
      prompt: preview.prompt,
      notes: preview.notes,
      hiddenPrompt: preview.hiddenPrompt,
      type: preview.type,
      lorebooks: lorebooks,
      sprites: sprites,
    );
  }
}

class CharPreview extends PlacedPersona {
  final int id;
  final String name;
  final String title;
  final String appearance;
  final String personality;
  final String scenario;
  final String greeting;
  final String prompt;
  final String notes;
  final String hiddenPrompt;
  final CharType type;

  String get titleName => title.isNotEmpty ? title : name;

  CharPreview({
    required this.id,
    required this.name,
    super.avatar,
    super.crop,
    super.background,
    this.title = "",
    this.appearance = "",
    this.personality = "",
    this.scenario = "",
    this.greeting = "",
    this.prompt = "",
    this.notes = "",
    this.hiddenPrompt = "",
    required this.type,
  });

  factory CharPreview.fromDb(CharData data) {
    return CharPreview(
      id: data.id,
      name: data.name,
      title: data.title,
      avatar: data.avatar,
      crop: data.crop,
      background: data.background,
      appearance: data.appearance,
      personality: data.personality,
      scenario: data.scenario,
      greeting: data.greeting,
      prompt: data.prompt,
      notes: data.notes,
      hiddenPrompt: data.hiddenPrompt,
      type: data.type,
    );
  }
}

@DataClassName('CharData')
class Chars extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 255)();
  TextColumn get title => text().withDefault(const Constant(''))();
  TextColumn get avatar => text().nullable()();
  TextColumn get crop => text().nullable()();
  TextColumn get background => text().nullable()();
  TextColumn get type => textEnum<CharType>()();
  TextColumn get appearance => text().withDefault(const Constant(''))();
  TextColumn get personality => text().withDefault(const Constant(''))();
  TextColumn get scenario => text().withDefault(const Constant(''))();
  TextColumn get greeting => text().withDefault(const Constant(''))();
  TextColumn get prompt => text().withDefault(const Constant(''))();
  TextColumn get notes => text().withDefault(const Constant(''))();
  TextColumn get hiddenPrompt => text().withDefault(const Constant(''))();
}
