import 'dart:convert';
import 'package:den_ai/models/crop_data.dart';
import 'package:den_ai/models/persona.dart';
import 'package:den_ai/repositories/database.dart' show CharData;
import 'package:drift/drift.dart';
import 'lorebook.dart';
import 'package:path/path.dart' as p;

enum CharType { user, system }

class Char extends CharPreview {
  final List<Lorebook> lorebooks;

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
  });

  factory Char.fromDb(CharData data, {required List<Lorebook> lorebooks}) {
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
    );
  }
}

class CharPreview extends Persona {
  final int id;
  final String name;
  final String title;
  final String? avatar;
  final String? crop;
  final String? background;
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
    this.avatar,
    this.crop,
    this.background,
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

  @override
  String? getAvatar(String baseUrl) =>
      avatar != null && avatar!.isNotEmpty && !avatar!.contains('default')
      ? p.join(baseUrl, avatar)
      : null;

  String? getBackground(String baseUrl) =>
      background != null && background!.isNotEmpty ? p.join(baseUrl, background) : null;

  @override
  CropData? getCropData() {
    if (crop == null || crop!.isEmpty) return null;
    final validJson = crop!.replaceAll("'", '"');
    final Map<String, dynamic> map = jsonDecode(validJson);
    return CropData.fromJson(map);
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
