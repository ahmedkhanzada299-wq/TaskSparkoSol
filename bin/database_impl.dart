import 'user_details_model.dart';
import 'package:drift/drift.dart';
import 'app_database.dart';
import 'user_details_interface.dart';

class UserDatabaseService implements IService<UserDetails> {
  final AppDatabase _database;

  UserDatabaseService(this._database);

  UsersCompanion _toCompanion(UserDetails user) {
    if (user.id == null) {
      throw ArgumentError('User ID cannot be null');
    }
    return UsersCompanion(
      id: Value(user.id!),
      name: Value(user.name),
      createdAt: Value(user.createdAt),
      userDataId: Value(user.data?.id),
      fName: Value(user.data?.fName),
      lName: Value(user.data?.lName),
      birthYear: Value(user.data?.birthYear),
      age: Value(user.data?.age),
      nationality: Value(user.data?.nationality),
    );
  }

  UserDetails _fromData(User data) {
    return UserDetails(
      id: data.id,
      name: data.name,
      createdAt: data.createdAt,
      data: UserData(
        id: data.userDataId,
        fName: data.fName,
        lName: data.lName,
        birthYear: data.birthYear,
        age: data.age,
        nationality: data.nationality,
      ),
    );
  }

  @override
  Future<void> create(UserDetails item) async {
    try {
      await _database
          .into(_database.users)
          .insert(_toCompanion(item), mode: InsertMode.insertOrRollback);
    } catch (e) {
      throw DatabaseException('Failed to create user: $e');
    }
  }

  @override
  Future<void> delete(String id) async {
    if (id.isEmpty) {
      throw ArgumentError('ID cannot be empty');
    }
    final deletedRows = await (_database.delete(
      _database.users,
    )..where((tbl) => tbl.id.equals(id))).go();
    if (deletedRows == 0) {
      throw DatabaseException('No user found with ID: $id');
    }
  }

  @override
  Future<void> deleteAll() async {
    try {
      await _database.delete(_database.users).go();
    } catch (e) {
      throw DatabaseException('Failed to delete all users: $e');
    }
  }

  @override
  Future<List<UserDetails>> findAll() async {
    try {
      final rows = await _database.select(_database.users).get();
      return rows.map<UserDetails>(_fromData).toList();
    } catch (e) {
      throw DatabaseException('Failed to fetch users: $e');
    }
  }

  @override
  Future<UserDetails?> findByID(String id) async {
    if (id.isEmpty) {
      throw ArgumentError('ID cannot be empty');
    }
    try {
      final row = await (_database.select(
        _database.users,
      )..where((tbl) => tbl.id.equals(id))).getSingleOrNull();
      return row != null ? _fromData(row) : null;
    } catch (e) {
      throw DatabaseException('Failed to fetch user with ID $id: $e');
    }
  }

  @override
  Future<void> update(String id, UserDetails updatedItem) async {
    if (id.isEmpty || updatedItem.id == null) {
      throw ArgumentError('ID cannot be empty or null');
    }
    try {
      final updatedRows = await (_database.update(
        _database.users,
      )..where((tbl) => tbl.id.equals(id))).write(_toCompanion(updatedItem));
      if (updatedRows == 0) {
        throw DatabaseException('No user found with ID: $id');
      }
    } catch (e) {
      throw DatabaseException('Failed to update user with ID $id: $e');
    }
  }
}

class DatabaseException implements Exception {
  final String message;
  DatabaseException(this.message);

  @override
  String toString() => 'DatabaseException: $message';
}
