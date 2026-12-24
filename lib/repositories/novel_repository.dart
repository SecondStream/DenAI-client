import 'package:den_ai/repositories/base_repository.dart';
import 'package:drift/drift.dart';
import 'package:den_ai/models/models.dart';

import 'database.dart';

class NovelRepository extends BaseRepository {
  NovelRepository(super.db);

  Future<Novel?> getNovelById(int novelId) async {
    final novelRow = await (db.select(
      db.novels,
    )..where((t) => t.id.equals(novelId))).getSingleOrNull();

    if (novelRow == null) return null;

    final locationQuery = db.select(db.novelLocations).join([
      leftOuterJoin(db.chars, db.chars.id.equalsExp(db.novelLocations.characterId)),
    ])..where(db.novelLocations.novelId.equals(novelId));

    final locationRows = await locationQuery.get();

    final locations = locationRows.map((row) {
      final locData = row.readTable(db.novelLocations);
      final charData = row.readTableOrNull(db.chars);

      return NovelLocation.fromDb(
        locData,
        character: charData != null ? CharPreview.fromDb(charData) : null,
      );
    }).toList();

    final lorebookQuery = db.select(db.novelLorebooks).join([
      innerJoin(db.lorebooks, db.lorebooks.id.equalsExp(db.novelLorebooks.lorebookId)),
      leftOuterJoin(db.loreEntries, db.loreEntries.lorebookId.equalsExp(db.lorebooks.id)),
    ])..where(db.novelLorebooks.novelId.equals(novelId));

    final lorebookRows = await lorebookQuery.get();

    final booksMap = <int, ({LorebookData book, List<LoreEntry> entries})>{};

    for (final row in lorebookRows) {
      final bookRow = row.readTable(db.lorebooks);
      final entryRow = row.readTableOrNull(db.loreEntries);

      final group = booksMap.putIfAbsent(bookRow.id, () => (book: bookRow, entries: <LoreEntry>[]));

      if (entryRow != null) {
        group.entries.add(LoreEntry.fromDb(entryRow));
      }
    }

    final lorebooks = booksMap.values
        .map((item) => Lorebook.fromDb(item.book, entries: item.entries))
        .toList();

    return Novel.fromDb(novelRow, locations: locations, lorebooks: lorebooks);
  }

  Future<NovelLocation?> getLocationById(int locationId) async {
    final query = db.select(db.novelLocations).join([
      leftOuterJoin(db.chars, db.chars.id.equalsExp(db.novelLocations.characterId)),
    ])..where(db.novelLocations.id.equals(locationId));

    final row = await query.getSingleOrNull();
    if (row == null) return null;

    final locData = row.readTable(db.novelLocations);
    final charData = row.readTableOrNull(db.chars);

    return NovelLocation.fromDb(
      locData,
      character: charData != null ? CharPreview.fromDb(charData) : null,
    );
  }

  Future<Map<int, String>> getUsedCharactersMap(int novelId, {int? excludeLocationId}) async {
    final query = db.selectOnly(db.novelLocations)
      ..addColumns([db.novelLocations.characterId, db.novelLocations.title])
      ..where(
        Expression.and([
          db.novelLocations.novelId.equals(novelId),
          db.novelLocations.characterId.isNotNull(),
          if (excludeLocationId != null) db.novelLocations.id.isNotValue(excludeLocationId),
        ]),
      );

    final rows = await query.get();
    return {
      for (final row in rows)
        row.read(db.novelLocations.characterId)!: row.read(db.novelLocations.title)!,
    };
  }

  Future<List<NovelLocation>> getAllLocations(int novelId) async {
    final query =
        db.select(db.novelLocations).join([
            leftOuterJoin(db.chars, db.chars.id.equalsExp(db.novelLocations.characterId)),
          ])
          ..where(db.novelLocations.novelId.equals(novelId))
          ..orderBy([OrderingTerm.asc(db.novelLocations.id)]);

    final rows = await query.get();
    return rows.map((row) {
      final data = row.readTable(db.novelLocations);
      final charData = row.readTableOrNull(db.chars);
      return NovelLocation.fromDb(
        data,
        character: charData != null ? CharPreview.fromDb(charData) : null,
      );
    }).toList();
  }

  Future<List<NovelPreview>> getAllNovels() async {
    final rows = await db.select(db.novels).get();
    return rows.map((row) => NovelPreview.fromDb(row)).toList();
  }

  Future<int> saveNovel({
    int? id,
    required String title,
    String? avatar,
    String? crop,
    String? background,
    String description = '',
    String scenario = '',
    String hiddenPrompt = '',
    String instructions = '',
    List<int> lorebookIds = const [],
  }) async {
    return await db.transaction(() async {
      final companion = NovelsCompanion(
        title: Value(title),
        avatar: Value(avatar),
        crop: Value(crop),
        background: Value(background),
        description: Value(description),
        scenario: Value(scenario),
        hiddenPrompt: Value(hiddenPrompt),
        instructions: Value(instructions),
      );

      final int novelId;
      if (id == null) {
        novelId = await db.into(db.novels).insert(companion);
      } else {
        novelId = id;
        await (db.update(db.novels)..where((t) => t.id.equals(id))).write(companion);

        await (db.delete(db.novelLorebooks)..where((t) => t.novelId.equals(id))).go();
      }

      if (lorebookIds.isNotEmpty) {
        await db.batch((batch) {
          batch.insertAll(
            db.novelLorebooks,
            lorebookIds
                .map((lbId) => NovelLorebooksCompanion.insert(novelId: novelId, lorebookId: lbId))
                .toList(),
          );
        });
      }

      return novelId;
    });
  }

  Future<int> saveLocation({
    int? id,
    required int novelId,
    int? characterId,
    required String title,
    String? avatar,
    String? crop,
    String? background,
    String greeting = '',
    String description = '',
    String scenario = '',
    String hiddenPrompt = '',
    String instructions = '',
    String publicKnowledge = '',
    bool isPublic = true,
    bool isInitial = false,
    bool isSocial = false,
    int? parentId,
  }) async {
    return await db.transaction(() async {
      final otherLocationsQuery = db.select(db.novelLocations)
        ..where((t) {
          final byNovel = t.novelId.equals(novelId);
          return id == null ? byNovel : Expression.and([byNovel, t.id.isNotValue(id)]);
        });
      final otherLocations = await otherLocationsQuery.get();

      bool effectiveIsInitial = isInitial;

      if (otherLocations.isEmpty) {
        effectiveIsInitial = true;
      } else if (effectiveIsInitial) {
        await (db.update(db.novelLocations)..where((t) => t.novelId.equals(novelId))).write(
          const NovelLocationsCompanion(isInitial: Value(false)),
        );
      } else {
        final hasAnotherInitial = otherLocations.any((l) => l.isInitial);
        if (!hasAnotherInitial) {
          await (db.update(db.novelLocations)..where((t) => t.id.equals(otherLocations.first.id)))
              .write(const NovelLocationsCompanion(isInitial: Value(true)));
        }
      }

      final companion = NovelLocationsCompanion(
        novelId: Value(novelId),
        characterId: Value(characterId),
        title: Value(title),
        avatar: Value(avatar),
        crop: Value(crop),
        background: Value(background),
        greeting: Value(greeting),
        description: Value(description),
        scenario: Value(scenario),
        hiddenPrompt: Value(hiddenPrompt),
        instructions: Value(instructions),
        publicKnowledge: Value(publicKnowledge),
        isPublic: Value(isPublic),
        isInitial: Value(effectiveIsInitial),
        isSocial: Value(isSocial),
        parentId: Value(parentId),
      );

      if (id == null) {
        return await db.into(db.novelLocations).insert(companion);
      } else {
        await (db.update(db.novelLocations)..where((t) => t.id.equals(id))).write(companion);
        return id;
      }
    });
  }

  Future<NovelSession> startSession({
    required int novelId,
    required String title,
    int? userCardId,
  }) async {
    final novel = await getNovelById(novelId);
    if (novel == null) throw Exception('Novel $novelId not found');

    final initialLocation =
        novel.locations.where((l) => l.isInitial).firstOrNull ?? novel.locations.firstOrNull;

    final sessionId = await db
        .into(db.novelSessions)
        .insert(
          NovelSessionsCompanion.insert(
            novelId: novelId,
            title: Value(title),
            userCardId: Value(userCardId),
            currentLocationId: Value(initialLocation?.id),
          ),
        );

    final session = await getSessionById(sessionId);
    return session!;
  }

  Future<List<NovelSessionPreview>> getAllSessions(int novelId) async {
    final rows =
        await (db.select(db.novelSessions)
              ..where((t) => t.novelId.equals(novelId))
              ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
            .get();

    return rows.map(NovelSessionPreview.fromDb).toList();
  }

  Future<NovelSession?> getSessionById(int sessionId) async {
    final sessionRow = await (db.select(
      db.novelSessions,
    )..where((t) => t.id.equals(sessionId))).getSingleOrNull();

    if (sessionRow == null) return null;

    final novel = await getNovelById(sessionRow.novelId);
    if (novel == null) return null;

    UserCard? userCard;
    if (sessionRow.userCardId != null) {
      final userCardRow = await (db.select(
        db.userCards,
      )..where((t) => t.id.equals(sessionRow.userCardId!))).getSingleOrNull();
      if (userCardRow != null) {
        userCard = UserCard.fromDb(userCardRow);
      }
    }

    return NovelSession.fromDb(sessionRow, novel: novel, userCard: userCard);
  }

  Future<void> updateSessionRumors(int id, String cleaned) async {
    await (db.update(
      db.novelSessions,
    )..where((t) => t.id.equals(id))).write(NovelSessionsCompanion(rumors: Value(cleaned)));
  }

  Future<NovelSessionNode> enterLocation({
    required NovelSession session,
    required NovelLocation location,
    required int? invitedCharacter,
  }) async {
    return await db.transaction(() async {
      final now = DateTime.now();
      await (db.update(db.novelSessions)..where((t) => t.id.equals(session.id))).write(
        NovelSessionsCompanion(
          currentLocationId: Value(location.id),
          invitedCharId: Value(invitedCharacter),
          locationEnterAt: Value(now),
        ),
      );

      final updatedSession = session.copyWith(
        currentLocationId: location.id,
        invitedCharId: invitedCharacter,
        locationEnterAt: now,
      );

      var nodeRow =
          await (db.select(db.novelSessionNodes)..where(
                (t) => t.novelSessionId.equals(session.id) & t.locationId.equals(location.id),
              ))
              .getSingleOrNull();

      if (nodeRow == null) {
        final nodeId = await db
            .into(db.novelSessionNodes)
            .insert(
              NovelSessionNodesCompanion.insert(
                novelSessionId: session.id,
                locationId: location.id,
              ),
            );

        nodeRow = await (db.select(
          db.novelSessionNodes,
        )..where((t) => t.id.equals(nodeId))).getSingle();
      }

      return NovelSessionNode.fromDb(nodeRow, session: updatedSession, location: location);
    });
  }

  Future<NovelSessionNode?> getSessionNode(NovelSession session, NovelLocation location) async {
    return await db.transaction(() async {
      var nodeRow =
          await (db.select(db.novelSessionNodes)..where(
                (t) => t.novelSessionId.equals(session.id) & t.locationId.equals(location.id),
              ))
              .getSingleOrNull();
      return nodeRow != null
          ? NovelSessionNode.fromDb(nodeRow, session: session, location: location)
          : null;
    });
  }

  Future<Set<int>> getVisitedLocationIds(int sessionId) async {
    final query = db.selectOnly(db.novelSessionNodes)
      ..addColumns([db.novelSessionNodes.locationId])
      ..where(db.novelSessionNodes.novelSessionId.equals(sessionId));

    final rows = await query.get();
    return rows.map((row) => row.read(db.novelSessionNodes.locationId)!).toSet();
  }

  Future<({List<String> imagePaths, List<int> sessionIds})> deleteNovel(int novelId) async {
    return await db.transaction(() async {
      final imagePaths = <String>[];

      final novelRow = await (db.select(
        db.novels,
      )..where((t) => t.id.equals(novelId))).getSingleOrNull();

      if (novelRow != null) {
        if (novelRow.avatar != null) imagePaths.add(novelRow.avatar!);
        if (novelRow.background != null) imagePaths.add(novelRow.background!);
      }

      final locationRows = await (db.select(
        db.novelLocations,
      )..where((t) => t.novelId.equals(novelId))).get();

      for (final loc in locationRows) {
        if (loc.avatar != null) imagePaths.add(loc.avatar!);
        if (loc.background != null) imagePaths.add(loc.background!);
      }

      final sessionQuery = db.selectOnly(db.novelSessions)
        ..addColumns([db.novelSessions.id])
        ..where(db.novelSessions.novelId.equals(novelId));

      final sessionRows = await sessionQuery.get();
      final sessionIds = sessionRows.map((r) => r.read(db.novelSessions.id)!).toList();

      if (sessionIds.isNotEmpty) {
        final nodeIdsQuery = db.selectOnly(db.novelSessionNodes)
          ..addColumns([db.novelSessionNodes.id])
          ..where(db.novelSessionNodes.novelSessionId.isIn(sessionIds));

        final nodeIds = (await nodeIdsQuery.get())
            .map((r) => r.read(db.novelSessionNodes.id)!)
            .toList();

        if (nodeIds.isNotEmpty) {
          await (db.delete(db.chats)..where((t) => t.novelSessionNodeId.isIn(nodeIds))).go();
        }
      }

      await (db.delete(db.novels)..where((t) => t.id.equals(novelId))).go();

      return (imagePaths: imagePaths, sessionIds: sessionIds);
    });
  }

  Future<List<String>> deleteLocation(int locationId) async {
    return await db.transaction(() async {
      final imagePaths = <String>[];

      final nodeIdsQuery = db.selectOnly(db.novelSessionNodes)
        ..addColumns([db.novelSessionNodes.id])
        ..where(db.novelSessionNodes.locationId.equals(locationId));
      final nodeIds = (await nodeIdsQuery.get())
          .map((r) => r.read(db.novelSessionNodes.id)!)
          .toList();

      if (nodeIds.isNotEmpty) {
        await (db.delete(db.chats)..where((t) => t.novelSessionNodeId.isIn(nodeIds))).go();
      }

      final locRow = await (db.select(
        db.novelLocations,
      )..where((t) => t.id.equals(locationId))).getSingleOrNull();

      if (locRow == null) return imagePaths;

      if (locRow.avatar != null) imagePaths.add(locRow.avatar!);
      if (locRow.background != null) imagePaths.add(locRow.background!);

      final wasInitial = locRow.isInitial;
      final novelId = locRow.novelId;

      await (db.delete(db.novelLocations)..where((t) => t.id.equals(locationId))).go();

      if (wasInitial) {
        final nextLocation =
            await (db.select(db.novelLocations)
                  ..where((t) => t.novelId.equals(novelId))
                  ..limit(1))
                .getSingleOrNull();

        if (nextLocation != null) {
          await (db.update(db.novelLocations)..where((t) => t.id.equals(nextLocation.id))).write(
            const NovelLocationsCompanion(isInitial: Value(true)),
          );
        }
      }

      return imagePaths;
    });
  }

  Future<void> deleteSession(int sessionId) async {
    await db.transaction(() async {
      final nodeIdsQuery = db.selectOnly(db.novelSessionNodes)
        ..addColumns([db.novelSessionNodes.id])
        ..where(db.novelSessionNodes.novelSessionId.equals(sessionId));

      final nodeIds = (await nodeIdsQuery.get())
          .map((r) => r.read(db.novelSessionNodes.id)!)
          .toList();

      if (nodeIds.isNotEmpty) {
        await (db.delete(db.chats)..where((t) => t.novelSessionNodeId.isIn(nodeIds))).go();
      }

      await (db.delete(db.novelSessions)..where((t) => t.id.equals(sessionId))).go();
    });
  }
}
