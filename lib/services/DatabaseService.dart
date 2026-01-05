import 'package:expense_tracker/model/Account.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseService {
  static final DatabaseService instance = DatabaseService._init();
  static Database? _database;

  DatabaseService._init();

   Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('expenses.db');
    return _database!;
  }

   Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path, 
      version: 2, 
      onCreate: _createDB,
      onUpgrade: (db, oldVersion, newVersion) async{
        if(oldVersion < 2){
          await db.execute('''
          CREATE TABLE transaction_history ( 
            transaction_id INTEGER PRIMARY KEY AUTOINCREMENT,
            username TEXT NOT NULL UNIQUE,
            transaction_type TEXT NOT NULL,
            amount INTEGER NOT NULL DEFAULT 0,
            description TEXT NOT NULL,
            FOREIGN KEY(username) REFERENCES users(username)
          )
      ''');
        }
      },
    );
  }

   Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE users ( 
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        username TEXT NOT NULL UNIQUE,
        password TEXT NOT NULL,
        balance INTEGER NOT NULL DEFAULT 0
      )
    ''');

    
  }

  Future close() async {
    final db = _database;
    if (db != null) {
      await db.close();
    }
  }
}
  

