import 'package:drift/drift.dart';

class Users extends Table {
  TextColumn get id => text()();
  TextColumn get name => text().nullable()();
  TextColumn get createdAt => text().nullable()();
  IntColumn get userDataId => integer().nullable()();
  TextColumn get fName => text().nullable()();
  TextColumn get lName => text().nullable()();
  TextColumn get birthYear => text().nullable()();
  IntColumn get age => integer().nullable()();
  TextColumn get nationality => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}
