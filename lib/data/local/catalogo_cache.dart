import 'package:express_bites/domain/entities/producto.dart';
import 'package:express_bites/domain/failures/falla.dart';
import 'package:path/path.dart' as path;
import 'package:sqflite/sqflite.dart';

/// Copia local del catálogo remoto. Es un detalle de la capa de datos.
/**abstract interface class CatalogoCache {
  Future<List<Producto>> leer();

  Future<void> reemplazar(List<Producto> productos);
}

class CatalogoCacheSqlite implements CatalogoCache {
  CatalogoCacheSqlite._(this._database);

  final Database _database;

  static Future<CatalogoCacheSqlite> abrir() async {
    final ruta = path.join(await getDatabasesPath(), 'express_bites_cache.db');
    final database = await openDatabase(
      ruta,
      version: 1,
      onCreate: (db, version) {
        return db.execute('''
          CREATE TABLE catalogo_cache (
            id TEXT PRIMARY KEY,
            nombre TEXT NOT NULL,
            categoria TEXT NOT NULL,
            precio REAL NOT NULL,
            minutos INTEGER NOT NULL,
            disponible INTEGER NOT NULL
          )
        ''');
      },
    );
    return CatalogoCacheSqlite._(database);
  }

  @override
  Future<List<Producto>> leer() async {
    try {
      final filas = await _database.query(
        'catalogo_cache',
        orderBy: 'id ASC',
      );
      return [
        for (final fila in filas)
          Producto(
            id: fila['id'] as String,
            nombre: fila['nombre'] as String,
            categoria: fila['categoria'] as String,
            precio: (fila['precio'] as num).toDouble(),
            minutosPreparacion: fila['minutos'] as int,
            disponible: fila['disponible'] == 1,
          ),
      ];
    } on DatabaseException {
      throw const Falla('base-local');
    }
  }

  @override
  Future<void> reemplazar(List<Producto> productos) async {
    try {
      await _database.transaction((tx) async {
        await tx.delete('catalogo_cache');
        for (final p in productos) {
          await tx.insert('catalogo_cache', {
            'id': p.id,
            'nombre': p.nombre,
            'categoria': p.categoria,
            'precio': p.precio,
            'minutos': p.minutosPreparacion,
            'disponible': p.disponible ? 1 : 0,
          });
        }
      });
    } on DatabaseException {
      throw const Falla('base-local');
    }
  }
}
**/
