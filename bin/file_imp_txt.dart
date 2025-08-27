import 'dart:io';
import 'user_details_interface.dart';
import 'user_details_model.dart';

class UserFileTxtService implements IService<UserDetails> {
  static const String filePath = "./users.txt";

  /// Convert UserDetails to human-readable text
  String _serialize(UserDetails user) {
    final data = user.data;
    return '''
id: ${user.id ?? ''}
name: ${user.name ?? ''}
createdAt: ${user.createdAt ?? ''}
data.id: ${data?.id ?? ''}
data.fName: ${data?.fName ?? ''}
data.lName: ${data?.lName ?? ''}
data.birthYear: ${data?.birthYear ?? ''}
data.age: ${data?.age ?? ''}
data.nationality: ${data?.nationality ?? ''}
---''';
  }

  /// Convert a block of text back to UserDetails
  UserDetails _deserialize(String block) {
    final lines = block.split('\n');
    Map<String, String> map = {};
    for (var line in lines) {
      if (line.contains(':')) {
        final parts = line.split(':');
        final key = parts[0].trim();
        final value = parts.sublist(1).join(':').trim();
        map[key] = value;
      }
    }
    return UserDetails(
      id: map['id'],
      name: map['name'],
      createdAt: map['createdAt'],
      data: UserData(
        id: map['data.id']?.isNotEmpty == true
            ? int.tryParse(map['data.id']!)
            : null,
        fName: map['data.fName'],
        lName: map['data.lName'],
        birthYear: map['data.birthYear'],
        age: map['data.age']?.isNotEmpty == true
            ? int.tryParse(map['data.age']!)
            : null,
        nationality: map['data.nationality'],
      ),
    );
  }

  /// Read all users (async)
  Future<List<UserDetails>> _readUsers() async {
    final file = File(filePath);

    if (!await file.exists()) {
      await file.writeAsString('');
      return [];
    }

    final content = await file.readAsString();
    if (content.trim().isEmpty) return [];

    final blocks = content
        .split('---')
        .where((b) => b.trim().isNotEmpty)
        .toList();
    return blocks.map(_deserialize).toList();
  }

  /// Write all users (async)
  Future<void> _writeUsers(List<UserDetails> users) async {
    final file = File(filePath);
    final content = users.map(_serialize).join('\n');
    await file.writeAsString(content);
  }

  @override
  Future<void> create(UserDetails item) async {
    final users = await _readUsers();
    final updatedItem = item.id == null
        ? item.copyWith(id: DateTime.now().millisecondsSinceEpoch.toString())
        : item;
    users.add(updatedItem);
    await _writeUsers(users);
  }

  @override
  Future<void> delete(String id) async {
    final users = await _readUsers();
    users.removeWhere((user) => user.id == id);
    await _writeUsers(users);
  }

  @override
  Future<void> deleteAll() async {
    await _writeUsers([]);
  }

  @override
  Future<List<UserDetails>> findAll() async {
    return await _readUsers();
  }

  @override
  Future<UserDetails?> findByID(String id) async {
    final users = await _readUsers();
    try {
      return users.firstWhere((user) => user.id == id);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> update(String id, UserDetails updatedItem) async {
    final users = await _readUsers();
    final index = users.indexWhere((user) => user.id == id);

    if (index == -1) {
      throw Exception("User with ID $id not found");
    }

    users[index] = updatedItem.copyWith(id: id);
    await _writeUsers(users);
  }
}
