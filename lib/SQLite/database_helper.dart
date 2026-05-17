import 'package:login_auth/JSON/users.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  final databaseName = "auth.db";
  String user = '''
  CREATE TABLE users (
    userId INTEGER PRIMARY KEY AUTOINCREMENT,
    fullName TEXT,
    email TEXT,
    userName TEXT UNIQUE,
    userPassword TEXT 
  )
  ''';
  //Connection is ready
  Future<Database> initDB() async {
    final databasePath = await getDatabasesPath();
    final path = join(databasePath, databaseName);
    return openDatabase(path, version: 1, onCreate: (db, version) async {
      db.execute(user);
    });
  }

  //Function methods
  //Authentication
  Future<bool> authenticate(Users user) async {
    final Database db = await initDB();
    var result = await db.rawQuery(
        "select * from users where userName = '${user.userName}' AND userPassword = '${user.password}' ");
    if (result.isNotEmpty) {
      return true;
    } else {
      return false;
    }
  }

  //SIGN UP
  Future<int> createUser(Users user) async {
    final Database db = await initDB();
    return db.insert("users", user.toMap());
  }

  //Get Current User details
  Future<Users?> getUser(String userName) async {
    final Database db = await initDB();
    var res =
        await db.query("users", where: "userName = ?", whereArgs: [userName]);
    return res.isNotEmpty? Users.fromMap(res.first):null;
  }
}
