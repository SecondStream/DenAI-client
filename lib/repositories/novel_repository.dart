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
    ])..where(db.novelLorebooks.novelId.equals(novelId));

    final lorebookRows = await lorebookQuery.get();
    final lorebooks = lorebookRows
        .map((row) => LorebookPreview.fromDb(row.readTable(db.lorebooks)))
        .toList();

    return Novel.fromDb(novelRow, locations: locations, lorebooks: lorebooks);
  }

  Future<List<NovelPreview>> getAllNovels() async {
    final rows = await db.select(db.novels).get();
    return rows.map((row) => NovelPreview.fromDb(row)).toList();
  }

  Future<int> createNovel({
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
      final novelId = await db
          .into(db.novels)
          .insert(
            NovelsCompanion.insert(
              title: Value(title),
              avatar: Value(avatar),
              crop: Value(crop),
              background: Value(background),
              description: Value(description),
              scenario: Value(scenario),
              hiddenPrompt: Value(hiddenPrompt),
              instructions: Value(instructions),
            ),
          );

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

  Future<void> updateNovel({
    required int id,
    required String title,
    String? avatar,
    String? crop,
    String? background,
    required String description,
    required String scenario,
    required String hiddenPrompt,
    required String instructions,
    required List<int> lorebookIds,
  }) async {
    await db.transaction(() async {
      await (db.update(db.novels)..where((t) => t.id.equals(id))).write(
        NovelsCompanion(
          title: Value(title),
          avatar: Value(avatar),
          crop: Value(crop),
          background: Value(background),
          description: Value(description),
          scenario: Value(scenario),
          hiddenPrompt: Value(hiddenPrompt),
          instructions: Value(instructions),
        ),
      );

      await (db.delete(db.novelLorebooks)..where((t) => t.novelId.equals(id))).go();

      if (lorebookIds.isNotEmpty) {
        await db.batch((batch) {
          batch.insertAll(
            db.novelLorebooks,
            lorebookIds
                .map((lbId) => NovelLorebooksCompanion.insert(novelId: id, lorebookId: lbId))
                .toList(),
          );
        });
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

  Future<NovelSessionNode> enterLocation({
    required NovelSession session,
    required NovelLocation location,
  }) async {
    return await db.transaction(() async {
      await (db.update(db.novelSessions)..where((t) => t.id.equals(session.id))).write(
        NovelSessionsCompanion(currentLocationId: Value(location.id)),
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

      return NovelSessionNode.fromDb(nodeRow, session: session, location: location);
    });
  }

  Future<int> createLocation({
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
    bool isPublic = false,
    bool isInitial = false,
    int? parentId,
  }) async {
    return await db.transaction(() async {
      if (isInitial) {
        await (db.update(db.novelLocations)..where((t) => t.novelId.equals(novelId))).write(
          const NovelLocationsCompanion(isInitial: Value(false)),
        );
      }

      return await db
          .into(db.novelLocations)
          .insert(
            NovelLocationsCompanion.insert(
              novelId: novelId,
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
              isInitial: Value(isInitial),
              parentId: Value(parentId),
            ),
          );
    });
  }

  Future<void> updateLocation({
    required int id,
    required int novelId,
    int? characterId,
    required String title,
    String? avatar,
    String? crop,
    String? background,
    required String greeting,
    required String description,
    required String scenario,
    required String hiddenPrompt,
    required String instructions,
    required String publicKnowledge,
    required bool isPublic,
    required bool isInitial,
    int? parentId,
  }) async {
    await db.transaction(() async {
      if (isInitial) {
        await (db.update(db.novelLocations)..where((t) => t.novelId.equals(novelId))).write(
          const NovelLocationsCompanion(isInitial: Value(false)),
        );
      }

      await (db.update(db.novelLocations)..where((t) => t.id.equals(id))).write(
        NovelLocationsCompanion(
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
          isInitial: Value(isInitial),
          parentId: Value(parentId),
        ),
      );
    });
  }

  Future<void> deleteLocation(int id) async {
    await (db.delete(db.novelLocations)..where((t) => t.id.equals(id))).go();
  }

  Future<Set<int>> getVisitedLocationIds(int sessionId) async {
    final query = db.selectOnly(db.novelSessionNodes)
      ..addColumns([db.novelSessionNodes.locationId])
      ..where(db.novelSessionNodes.novelSessionId.equals(sessionId));

    final rows = await query.get();
    return rows.map((row) => row.read(db.novelSessionNodes.locationId)!).toSet();
  }
}
