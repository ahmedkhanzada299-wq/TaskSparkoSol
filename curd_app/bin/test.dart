import 'app_database.dart';
import 'database_impl.dart';
import 'user_details_model.dart';

void main() async {
  final database = AppDatabase();
  final userService = UserDatabaseService(database);

  try {
    // Create a user
    final user = UserDetails(
      id: '1',
      name: 'Ahmed',
      createdAt: DateTime.now().toIso8601String(),
      data: UserData(
        id: 101,
        fName: 'Ahmed',
        lName: 'Khan',
        age: 30,
        nationality: 'Pakistani',
        birthYear: '2002',
      ),
    );
    await userService.create(user);
    print('User created');

    final fetchedUser = await userService.findByID('1');
    print('Fetched user: $fetchedUser');

    final updatedUser = user.copyWith(name: 'John Smith');
    await userService.update('1', updatedUser);
    print('User updated');

    final allUsers = await userService.findAll();
    print('All users: $allUsers');

    await userService.delete('1');
    print('User deleted');

    await userService.deleteAll();
    print('All users deleted');
  } catch (e) {
    print('Error: $e');
  } finally {
    await database.close();
  }
}
