import 'package:drift/drift.dart';
import 'package:path/path.dart' as p;

import '../repositories/database.dart' show CharMediaData;
import 'char.dart';

enum MediaType { sprite, emotion }

class CharMedia {
  final int id;
  final int charId;
  final MediaType type;
  final String name;
  final String path;

  CharMedia._({
    required this.id,
    required this.charId,
    required this.type,
    required this.name,
    required this.path,
  });

  factory CharMedia.fromDb(CharMediaData data) {
    return CharMedia._(
      id: data.id,
      charId: data.charId,
      type: data.type,
      name: data.name,
      path: data.path,
    );
  }

  String getPath(String basePath) {
    return p.join(basePath, path);
  }
}

@DataClassName('CharMediaData')
class CharMedias extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get charId => integer().references(Chars, #id, onDelete: KeyAction.cascade)();
  TextColumn get type => textEnum<MediaType>()();
  TextColumn get name => text()();
  TextColumn get path => text()();
}
