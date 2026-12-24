import 'dart:typed_data';

import 'package:den_ai/models/character_card.dart';

class ImportedNovelBundle {
  final String title;
  final String description;
  final String scenario;
  final String hiddenPrompt;
  final String instructions;
  final Uint8List? coverBytes;
  final String? coverExt;
  final Uint8List? backgroundBytes;
  final String? backgroundExt;
  final List<ImportedNovelLorebook> lorebooks;
  final List<ImportedNovelCharacter> characters;
  final List<ImportedNovelLocation> locations;

  const ImportedNovelBundle({
    required this.title,
    required this.description,
    required this.scenario,
    required this.hiddenPrompt,
    required this.instructions,
    this.coverBytes,
    this.coverExt,
    this.backgroundBytes,
    this.backgroundExt,
    this.lorebooks = const [],
    this.characters = const [],
    this.locations = const [],
  });
}

class ImportedNovelLorebook {
  final String name;
  final String description;
  final List<({String title, String content})> entries;

  const ImportedNovelLorebook({
    required this.name,
    required this.description,
    required this.entries,
  });
}

class ImportedNovelCharacter {
  final String key;
  final ImportedCardData cardData;
  final Uint8List? avatarBytes;
  final String hiddenPrompt;
  final List<ImportedNovelMedia> media;

  const ImportedNovelCharacter({
    required this.key,
    required this.cardData,
    this.avatarBytes,
    this.hiddenPrompt = '',
    this.media = const [],
  });
}

class ImportedNovelMedia {
  final String type;
  final String name;
  final Uint8List bytes;
  final String ext;

  const ImportedNovelMedia({
    required this.type,
    required this.name,
    required this.bytes,
    required this.ext,
  });
}

class ImportedNovelLocation {
  final String key;
  final String title;
  final String description;
  final String scenario;
  final String hiddenPrompt;
  final String instructions;
  final String publicKnowledge;
  final String greeting;
  final bool isPublic;
  final bool isInitial;
  final bool isSocial;
  final Uint8List? backgroundBytes;
  final String? backgroundExt;
  final Uint8List? coverBytes;
  final String? coverExt;
  final String? characterKey;

  const ImportedNovelLocation({
    required this.key,
    required this.title,
    required this.description,
    required this.scenario,
    required this.hiddenPrompt,
    required this.instructions,
    required this.publicKnowledge,
    required this.greeting,
    required this.isPublic,
    required this.isInitial,
    required this.isSocial,
    this.backgroundBytes,
    this.backgroundExt,
    this.coverBytes,
    this.coverExt,
    this.characterKey,
  });
}
