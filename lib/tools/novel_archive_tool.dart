import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:archive/archive.dart';
import 'package:den_ai/application/env.dart';
import 'package:den_ai/consts/consts.dart';
import 'package:den_ai/models/models.dart';
import 'package:den_ai/models/char_media.dart';
import 'package:path/path.dart' as p;

import 'character_card_tool.dart';

class NovelArchiveTool {
  static Future<Uint8List> exportNovel({
    required Novel novel,
    required String creatorName,
    required List<CharMedia> media,
    File? overrideCoverFile,
    File? overrideBgFile,
  }) async {
    final archive = Archive();

    void addBytes(String archivePath, Uint8List bytes) {
      archive.addFile(ArchiveFile.bytes(archivePath, bytes));
    }

    final charIdToKey = <int, String>{};
    final charactersJson = <Map<String, dynamic>>[];

    final locations = novel.locations;
    final characters = locations.map((l) => l.character).nonNulls;

    if (characters.isNotEmpty) {
      var charIdx = 0;
      for (final preview in characters) {
        final sprites = media
            .where((m) => m.charId == preview.id && m.type == MediaType.sprite)
            .toList();
        final char = Char.fromPreview(preview, lorebooks: [], sprites: sprites);
        final key = '$charIdx';
        charIdToKey[char.id] = key;
        charIdx++;

        Uint8List? avatarBytes;
        final avatarPath = char.getAvatar(AppEnv.supportDir);
        if (avatarPath != null && await File(avatarPath).exists()) {
          avatarBytes = await File(avatarPath).readAsBytes();
        }

        final cardRes = await CharacterCardTool.exportCard(
          character: char,
          avatarBytes: avatarBytes,
          userNickname: creatorName,
        );

        final hasPng = cardRes.cardPng != null;
        final cardArchivePath = 'characters/$key/card.${hasPng ? 'png' : 'json'}';
        addBytes(cardArchivePath, cardRes.cardPng ?? utf8.encode(jsonEncode(cardRes.cardJson)));

        final mediaJson = <Map<String, dynamic>>[];
        for (final sprite in char.sprites) {
          final spritePath = sprite.getPath(AppEnv.supportDir);
          if (await File(spritePath).exists()) {
            final spriteArchivePath =
                'characters/$key/media/sprite_${sprite.name}${p.extension(spritePath)}';
            addBytes(spriteArchivePath, await File(spritePath).readAsBytes());
            mediaJson.add({'type': 'sprite', 'name': sprite.name, 'file': spriteArchivePath});
          }
        }

        charactersJson.add({'key': key, 'cardFile': cardArchivePath, 'media': mediaJson});
      }
    }

    final locationsJson = <Map<String, dynamic>>[];
    if (locations.isNotEmpty) {
      for (var i = 0; i < locations.length; i++) {
        final loc = locations[i];
        final locKey = '$i';

        String? bgArchivePath;
        final bgPath = loc.getBackground(AppEnv.supportDir);
        if (bgPath != null && await File(bgPath).exists()) {
          bgArchivePath = 'locations/$locKey/background${p.extension(bgPath)}';
          addBytes(bgArchivePath, await File(bgPath).readAsBytes());
        }

        String? coverArchivePath;
        final coverPath = loc.getAvatar(AppEnv.supportDir);
        if (coverPath != null && await File(coverPath).exists()) {
          coverArchivePath = 'locations/$locKey/cover${p.extension(coverPath)}';
          addBytes(coverArchivePath, await File(coverPath).readAsBytes());
        }

        locationsJson.add({
          'key': locKey,
          'title': loc.title,
          'description': loc.description,
          'scenario': loc.scenario,
          'hiddenPrompt': CharacterCardTool.toBase64(loc.hiddenPrompt),
          'instructions': loc.instructions,
          'publicKnowledge': loc.publicKnowledge,
          'greeting': loc.greeting,
          'isPublic': loc.isPublic,
          'isInitial': loc.isInitial,
          'isSocial': loc.isSocial,
          'backgroundFile': bgArchivePath,
          'coverFile': coverArchivePath,
          'characterKey': loc.character?.id != null ? charIdToKey[loc.character!.id] : null,
        });
      }
    }

    final novelLorebooks = novel.lorebooks;
    final lorebooksJson = novelLorebooks
        .map(
          (book) => {
            'name': book.name,
            'description': book.about,
            'entries': book.entries.map((e) => {'title': e.title, 'content': e.content}).toList(),
          },
        )
        .toList();

    String? coverArchivePath;
    if (overrideCoverFile != null &&
        overrideCoverFile.path.isNotEmpty &&
        await overrideCoverFile.exists()) {
      coverArchivePath = 'cover${p.extension(overrideCoverFile.path)}';
      addBytes(coverArchivePath, await overrideCoverFile.readAsBytes());
    } else {
      final coverPath = novel.getAvatar(AppEnv.supportDir);
      if (coverPath != null && await File(coverPath).exists()) {
        coverArchivePath = 'cover${p.extension(coverPath)}';
        addBytes(coverArchivePath, await File(coverPath).readAsBytes());
      }
    }

    String? bgArchivePath;
    if (overrideBgFile != null && overrideBgFile.path.isNotEmpty && await overrideBgFile.exists()) {
      bgArchivePath = 'background${p.extension(overrideBgFile.path)}';
      addBytes(bgArchivePath, await overrideBgFile.readAsBytes());
    } else {
      final bgPath = novel.getBackground(AppEnv.supportDir);
      if (bgPath != null && await File(bgPath).exists()) {
        bgArchivePath = 'background${p.extension(bgPath)}';
        addBytes(bgArchivePath, await File(bgPath).readAsBytes());
      }
    }

    final manifest = {
      'schemaVersion': 1,
      'title': novel.title,
      'description': novel.description,
      'scenario': novel.scenario,
      'hiddenPrompt': CharacterCardTool.toBase64(novel.hiddenPrompt),
      'instructions': novel.instructions,
      'coverFile': coverArchivePath,
      'backgroundFile': bgArchivePath,
      'meta': {'author': creatorName},
      'lorebooks': lorebooksJson,
      'characters': charactersJson,
      'locations': locationsJson,
    };

    addBytes('novel.json', utf8.encode(jsonEncode(manifest)));

    final encoded = ZipEncoder().encode(archive);
    return Uint8List.fromList(encoded);
  }

  static String _decodeHiddenPrompt(dynamic raw) {
    if (raw is! String || raw.isEmpty) return '';
    try {
      return CharacterCardTool.fromBase64(raw);
    } catch (_) {
      return '';
    }
  }

  static ImportedNovelBundle importNovel(Uint8List zipBytes) {
    final archive = ZipDecoder().decodeBytes(zipBytes);

    final filesByPath = <String, ArchiveFile>{};
    for (final entry in archive) {
      if (entry.isFile) {
        filesByPath[entry.name.replaceAll('\\', '/')] = entry;
      }
    }

    Uint8List? readBytes(String? archivePath) {
      if (archivePath == null || archivePath.isEmpty) return null;
      final entry = filesByPath[archivePath];
      if (entry == null) return null;
      return Uint8List.fromList(entry.content as List<int>);
    }

    String? getExt(String? archivePath) {
      if (archivePath == null || archivePath.isEmpty) return null;
      final ext = p.extension(archivePath);
      return ext.isNotEmpty ? ext : null;
    }

    final manifestBytes = readBytes('novel.json');
    if (manifestBytes == null) {
      throw Exception('Invalid novel archive: novel.json not found');
    }

    final manifest = jsonDecode(utf8.decode(manifestBytes)) as Map<String, dynamic>;
    final schemaVersion = manifest['schemaVersion'] as int? ?? 1;
    if (schemaVersion > 1) {
      throw Exception('Unsupported novel schema version: $schemaVersion');
    }

    final coverFile = manifest['coverFile'] as String?;
    final backgroundFile = manifest['backgroundFile'] as String?;

    final rawLorebooks = manifest['lorebooks'] as List<dynamic>? ?? [];
    final lorebooks = rawLorebooks.map((rawBook) {
      final bookMap = rawBook as Map<String, dynamic>;
      final rawEntries = bookMap['entries'] as List<dynamic>? ?? [];

      final entries = rawEntries
          .map((e) => e as Map<String, dynamic>)
          .map((e) => (title: e['title'] as String? ?? '', content: e['content'] as String? ?? ''))
          .where((e) => e.title.isNotEmpty || e.content.isNotEmpty)
          .toList();

      return ImportedNovelLorebook(
        name: bookMap['name'] as String? ?? 'Novel Lorebook',
        description: bookMap['description'] as String? ?? '',
        entries: entries,
      );
    }).toList();

    final characters = <ImportedNovelCharacter>[];
    final rawCharacters = manifest['characters'] as List<dynamic>? ?? [];

    for (final rawChar in rawCharacters) {
      final charMap = rawChar as Map<String, dynamic>;
      final key = charMap['key'] as String?;
      final cardFilePath = charMap['cardFile'] as String?;
      if (key == null || cardFilePath == null) continue;

      final cardBytes = readBytes(cardFilePath);
      if (cardBytes == null) {
        throw Exception('Character card file missing: $cardFilePath');
      }

      final (importedData, isPng) = CharacterCardTool.importCard(cardBytes);
      if (importedData == null) {
        throw Exception('Failed to parse character card: $cardFilePath');
      }

      final media = <ImportedNovelMedia>[];
      final rawMediaList = charMap['media'] as List<dynamic>? ?? [];
      for (final rawMedia in rawMediaList) {
        final mediaMap = rawMedia as Map<String, dynamic>;
        final type = mediaMap['type'] as String?;
        final name = mediaMap['name'] as String?;
        final filePath = mediaMap['file'] as String?;
        if (type == null || name == null || filePath == null) continue;

        final fileBytes = readBytes(filePath);
        if (fileBytes != null) {
          media.add(
            ImportedNovelMedia(
              type: type,
              name: name,
              bytes: fileBytes,
              ext: getExt(filePath) ?? '.webp',
            ),
          );
        }
      }

      characters.add(
        ImportedNovelCharacter(
          key: key,
          cardData: importedData,
          avatarBytes: isPng ? cardBytes : null,
          hiddenPrompt: _decodeHiddenPrompt(importedData.extensions[Consts.hiddenPromptName]),
          media: media,
        ),
      );
    }

    final locations = <ImportedNovelLocation>[];
    final rawLocations = manifest['locations'] as List<dynamic>? ?? [];

    for (var i = 0; i < rawLocations.length; i++) {
      final locMap = rawLocations[i] as Map<String, dynamic>;
      final locBgFile = locMap['backgroundFile'] as String?;
      final locCoverFile = locMap['coverFile'] as String?;

      locations.add(
        ImportedNovelLocation(
          key: locMap['key'] as String? ?? 'loc_$i',
          title: locMap['title'] as String? ?? '',
          description: locMap['description'] as String? ?? '',
          scenario: locMap['scenario'] as String? ?? '',
          hiddenPrompt: _decodeHiddenPrompt(locMap['hiddenPrompt']),
          instructions: locMap['instructions'] as String? ?? '',
          publicKnowledge: locMap['publicKnowledge'] as String? ?? '',
          greeting: locMap['greeting'] as String? ?? '',
          isPublic: locMap['isPublic'] as bool? ?? false,
          isInitial: locMap['isInitial'] as bool? ?? false,
          isSocial: locMap['isSocial'] as bool? ?? false,
          backgroundBytes: readBytes(locBgFile),
          backgroundExt: getExt(locBgFile),
          coverBytes: readBytes(locCoverFile),
          coverExt: getExt(locCoverFile),
          characterKey: locMap['characterKey'] as String?,
        ),
      );
    }

    return ImportedNovelBundle(
      title: manifest['title'] as String? ?? 'Imported Novel',
      description: manifest['description'] as String? ?? '',
      scenario: manifest['scenario'] as String? ?? '',
      hiddenPrompt: _decodeHiddenPrompt(manifest['hiddenPrompt']),
      instructions: manifest['instructions'] as String? ?? '',
      coverBytes: readBytes(coverFile),
      coverExt: getExt(coverFile),
      backgroundBytes: readBytes(backgroundFile),
      backgroundExt: getExt(backgroundFile),
      lorebooks: lorebooks,
      characters: characters,
      locations: locations,
    );
  }
}
