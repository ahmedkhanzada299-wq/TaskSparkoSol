import 'dart:io';
import 'dart:typed_data';
import 'user_details_model.dart';
import '../bin/user_details_interface.dart';

class UserBinaryBitService implements IService<UserDetails> {
  final String filePath =
      "${Directory.current.path}${Platform.pathSeparator}fileStorage_bits.bin";

  Future<RandomAccessFile> _getFile({FileMode mode = FileMode.append}) async {
    final file = File(filePath);
    if (!(await file.exists())) await file.create(recursive: true);
    return file.open(mode: mode);
  }

  void _writeString(BytesBuilder buffer, String? str) {
    final value = str ?? "";
    final utf8Bytes = Uint8List.fromList(value.codeUnits);
    buffer.addByte(utf8Bytes.length);
    buffer.add(utf8Bytes);
  }

  String _readString(Uint8List bytes, int offset, void Function(int) move) {
    final len = bytes[offset];
    move(1);
    final str = String.fromCharCodes(
      bytes.sublist(offset + 1 - 1, offset + len),
    );
    move(len);
    return str;
  }

  @override
  Future<void> create(UserDetails user) async {
    if (user.data == null) return;

    final raf = await _getFile(mode: FileMode.append);
    final buffer = BytesBuilder();

    final data = user.data!;

    _writeString(buffer, user.id);
    _writeString(buffer, user.name);
    _writeString(buffer, user.createdAt);

    final userId = ByteData(4)..setInt32(0, data.id ?? -1, Endian.little);
    buffer.add(userId.buffer.asUint8List());

    _writeString(buffer, data.fName);
    _writeString(buffer, data.lName);

    buffer.addByte(data.age ?? 0);

    _writeString(buffer, data.nationality);
    _writeString(buffer, data.birthYear);

    await raf.writeFrom(buffer.toBytes());
    await raf.close();
    print("User saved in binary format.");
  }

  @override
  Future<List<UserDetails>> list() async {
    final raf = await _getFile(mode: FileMode.read);
    final fileLength = await raf.length();
    final bytes = await raf.read(fileLength);
    await raf.close();

    final users = <UserDetails>[];
    int offset = 0;
    void move(int n) => offset += n;

    while (offset < bytes.length) {
      final id = _readString(bytes, offset, move);
      final name = _readString(bytes, offset, move);
      final createdAt = _readString(bytes, offset, move);

      final userId = ByteData.sublistView(
        bytes,
        offset,
        offset + 4,
      ).getInt32(0, Endian.little);
      move(4);

      final fName = _readString(bytes, offset, move);
      final lName = _readString(bytes, offset, move);

      final age = bytes[offset];
      move(1);

      final nationality = _readString(bytes, offset, move);
      final birthYear = _readString(bytes, offset, move);

      users.add(
        UserDetails(
          id: id,
          name: name,
          createdAt: createdAt,
          data: UserData(
            id: userId == -1 ? null : userId,
            fName: fName,
            lName: lName,
            age: age == 0 ? null : age,
            nationality: nationality,
            birthYear: birthYear,
          ),
        ),
      );
    }

    return users;
  }

  @override
  Future<void> deleteAll() async {
    final file = File(filePath);
    if (await file.exists()) await file.writeAsBytes([]);
  }

  @override
  Future<UserDetails?> findById(String id) async {
    final users = await list();
    try {
      return users.firstWhere((u) => u.id == id);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> update(String id, UserDetails updated) async {
    final users = await list();
    final index = users.indexWhere((u) => u.id == id);
    if (index == -1) return;
    users[index] = updated;
    await _rewrite(users);
  }

  @override
  Future<void> delete(String id) async {
    final users = await list();
    final filtered = users.where((u) => u.id != id).toList();
    await _rewrite(filtered);
  }

  Future<void> _rewrite(List<UserDetails> users) async {
    final file = File(filePath);
    final raf = await file.open(mode: FileMode.write);

    for (var user in users) {
      final buffer = BytesBuilder();
      final data = user.data!;

      _writeString(buffer, user.id);
      _writeString(buffer, user.name);
      _writeString(buffer, user.createdAt);

      final userId = ByteData(4)..setInt32(0, data.id ?? -1, Endian.little);
      buffer.add(userId.buffer.asUint8List());

      _writeString(buffer, data.fName);
      _writeString(buffer, data.lName);

      buffer.addByte(data.age ?? 0);
      _writeString(buffer, data.nationality);
      _writeString(buffer, data.birthYear);

      await raf.writeFrom(buffer.toBytes());
    }

    await raf.close();
  }

  @override
  Future<List<UserDetails>> findAll() => list();

  @override
  Future<UserDetails?> findByID(String id) => findById(id);
}
