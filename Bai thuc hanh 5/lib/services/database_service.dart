import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
import '../models/user_model.dart';

class DatabaseService {
  DatabaseService._();
  static final DatabaseService instance = DatabaseService._();
  Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    final dir = await getApplicationDocumentsDirectory();
    _db = await openDatabase(
      '${dir.path}/users.db',
      version: 1,
      onCreate: (db, _) => db.execute(
        'CREATE TABLE Users(id TEXT PRIMARY KEY, name TEXT, email TEXT, age INTEGER)',
      ),
    );
    return _db!;
  }

  Future<void> insertUser(UserModel u) async =>
      (await database).insert('Users', u.toMap(), conflictAlgorithm: ConflictAlgorithm.replace);

  Future<List<UserModel>> getUsers() async =>
      (await (await database).query('Users', orderBy: 'name ASC')).map(UserModel.fromJson).toList();

  Future<void> editUser(UserModel u) async =>
      (await database).update('Users', u.toMap(), where: 'id = ?', whereArgs: [u.id]);

  Future<void> deleteUser(String id) async =>
      (await database).delete('Users', where: 'id = ?', whereArgs: [id]);
}