import 'package:sqflite/sqflite.dart';

class Helper {
  static Future<Database>? _database;

  static Future<Database> get database {
    return _database ??= openDatabase(
      'bdusuarios.db',
      version: 1,
      onCreate: (database, version) async {
        await database.execute('''
          CREATE TABLE proveedores(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            nombre TEXT not null,
            telefono TEXT,
            correo TEXT, 
          )
        ''');
      },
    );
  }
}
