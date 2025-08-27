import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'user_details_table.dart';
import 'package:path/path.dart' as path;
import 'dart:io';

part 'app_database.g.dart';

@DriftDatabase(tables: [Users])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (Migrator m) {
      return m.createAll();
    },
  );
}

QueryExecutor _openConnection() {
  final dbPath = path.join(Directory.current.path, 'app.db');
  return NativeDatabase(File(dbPath));
}
