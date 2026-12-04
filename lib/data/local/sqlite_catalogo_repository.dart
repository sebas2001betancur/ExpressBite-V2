import 'dart:async';

import 'package:express_bites/data/dtos/producto_dto.dart';
import 'package:express_bites/data/local/catalogo_inicial.dart';
import 'package:express_bites/domain/entities/nuevo_producto.dart';
import 'package:express_bites/domain/entities/producto.dart';
import 'package:express_bites/domain/failures/falla.dart';
import 'package:express_bites/domain/repositories/catalogo_repository.dart';
import 'package:path/path.dart' as path;
import 'package:sqflite/sqflite.dart';

/// Adaptador local de [CatalogoRepository] mediante SQLite.
///
/// Solo esta clase conoce sqflite, tablas, filas y consultas SQL.
/**class SqliteCatalogoRepository implements CatalogoRepository {
  SqliteCatalogoRepository._(this._database);

  final Database _database;
  final StreamController<void> _cambios = StreamController<void>.broadcast();

  static Future<SqliteCatalogoRepository> abrir() async {
    final directorio = await getDatabasesPath();
    final ruta = path.join(directorio, 'express_bites_catalogo.db');

    final database = await openDatabase(
      ruta,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE productos (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            nombre TEXT NOT NULL,
            categoria TEXT NOT NULL,
            precio REAL NOT NULL,
            minutos_preparacion INTEGER NOT NULL,
            disponible INTEGER NOT NULL DEFAULT 1
          )
        ''');

        // La semilla se ejecuta una sola vez, al crear la base. Si el personal
        // elimina todos los productos, no reaparecen al reiniciar la app.
        final batch = db.batch();
        for (final producto in catalogoInicial) {
          batch.insert('productos', {
            'nombre': producto.nombre,
            'categoria': producto.categoria,
            'precio': producto.precio,
            'minutos_preparacion': producto.minutosPreparacion,
            'disponible': producto.disponible ? 1 : 0,
          });
        }
        await batch.commit(noResult: true);
      },
    );

    return SqliteCatalogoRepository._(database);
  }

  @override
  Stream<List<Producto>> observar() async* {
    // Se suscribe a los cambios antes de hacer la lectura inicial para evitar
    // perder una modificación que ocurra mientras se consulta SQLite.
    final cambiosLocales = StreamController<void>();
    final suscripcion = _cambios.stream.listen((_) {
      if (!cambiosLocales.isClosed) cambiosLocales.add(null);
    });

    try {
      yield await _leer();
      await for (final _ in cambiosLocales.stream) {
        yield await _leer();
      }
    } on DatabaseException {
      throw const Falla('base-local');
    } on FormatException {
      throw const Falla('datos-corruptos');
    } finally {
      await suscripcion.cancel();
      await cambiosLocales.close();
    }
  }

  @override
  Future<void> agregar(NuevoProducto nuevo) async {
    try {
      await _database.insert('productos', {
        'nombre': nuevo.nombre,
        'categoria': nuevo.categoria,
        'precio': nuevo.precio,
        'minutos_preparacion': nuevo.minutosPreparacion,
        'disponible': 1,
      });
      _notificarCambio();
    } on DatabaseException {
      throw const Falla('base-local');
    }
  }

  @override
  Future<void> cargarMenuInicial(List<Producto> productos) async {
    try {
      await _database.transaction((tx) async {
        await tx.delete('productos');
        for (final producto in productos) {
          await tx.insert('productos', {
            'nombre': producto.nombre,
            'categoria': producto.categoria,
            'precio': producto.precio,
            'minutos_preparacion': producto.minutosPreparacion,
            'disponible': producto.disponible ? 1 : 0,
          });
        }
      });
      _notificarCambio();
    } on DatabaseException {
      throw const Falla('base-local');
    }
  }

  @override
  Future<void> cambiarDisponibilidad(String id, bool disponible) async {
    final idLocal = int.tryParse(id);
    if (idLocal == null) throw const Falla('id-invalido');

    try {
      await _database.update(
        'productos',
        {'disponible': disponible ? 1 : 0},
        where: 'id = ?',
        whereArgs: [idLocal],
      );
      _notificarCambio();
    } on DatabaseException {
      throw const Falla('base-local');
    }
  }

  @override
  Future<void> eliminar(String id) async {
    final idLocal = int.tryParse(id);
    if (idLocal == null) throw const Falla('id-invalido');

    try {
      await _database.delete(
        'productos',
        where: 'id = ?',
        whereArgs: [idLocal],
      );
      _notificarCambio();
    } on DatabaseException {
      throw const Falla('base-local');
    }
  }

  Future<List<Producto>> _leer() async {
    final filas = await _database.query(
      'productos',
      orderBy: 'rowid ASC',
    );
    return [for (final fila in filas) ProductoDto.desdeFila(fila).aEntidad()];
  }

  void _notificarCambio() {
    if (!_cambios.isClosed) _cambios.add(null);
  }

  Future<void> cerrar() async {
    await _cambios.close();
    await _database.close();
  }
}
**/
