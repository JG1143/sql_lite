import '../Data/model/proveedor.dart';
import 'helper.dart';

class ProveedorService {
  static Future<int> registrar( Proveedor proveedor) async {
    final database = await Helper.database;
    return database.insert('proveedores', proveedor.toMap());
  }

  static Future<int> actualizar(Proveedor proveedor) async {
    final id = proveedor.id;
    

    final database = await Helper.database;
    return database.update(
      'proveedores',
      proveedor.toMap(),
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  static Future<int> eliminar(int id) async {
    final database = await Helper.database;
    return database.delete(
      'proveedores',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  static Future<List<Proveedor>> listar() async {
    final database = await Helper.database;
    final rows = await database.query('proveedores', orderBy: 'id');
    return rows.map(Proveedor.fromMap).toList();
  }
}
