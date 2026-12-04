import 'dart:convert';

import 'package:express_bites/data/dtos/pedido_dto.dart';
import 'package:express_bites/domain/entities/pedido.dart';
import 'package:express_bites/domain/failures/falla.dart';
import 'package:express_bites/domain/repositories/ticket_local_repository.dart';
import 'package:path/path.dart' as path;
import 'package:sqflite/sqflite.dart';

/// Copia local de los pedidos del cliente para el ticket activo y el historial.
/// V2 mantiene su propio esquema SQLite, independiente del DTO de V1.
/**class TicketSqliteRepository implements TicketLocalRepository {
  TicketSqliteRepository._(this._database);

  final Database _database;

  static Future<TicketSqliteRepository> abrir() async {
    final ruta = path.join(await getDatabasesPath(), 'express_bites_tickets.db');
    final database = await openDatabase(
      ruta,
      version: 2,
      onCreate: (db, version) async {
        await db.execute(
          'CREATE TABLE tickets (uid TEXT PRIMARY KEY, json TEXT NOT NULL)',
        );
        await db.execute('''
          CREATE TABLE pedidos_guardados (
            id TEXT PRIMARY KEY,
            uid TEXT NOT NULL,
            creado_en INTEGER NOT NULL,
            json TEXT NOT NULL
          )
        ''');
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          await db.execute('''
            CREATE TABLE pedidos_guardados (
              id TEXT PRIMARY KEY,
              uid TEXT NOT NULL,
              creado_en INTEGER NOT NULL,
              json TEXT NOT NULL
            )
          ''');
          // Migra el ticket único guardado por versiones previas de V2.
          final antiguos = await db.query('tickets');
          for (final fila in antiguos) {
            final json = jsonDecode(fila['json'] as String);
            if (json is! Map) continue;
            final datos = Map<String, Object?>.from(json);
            final id = datos['id'];
            final uid = datos['uid'];
            final creado = datos['creadoEn'];
            if (id is! String || uid is! String || creado is! String) continue;
            final creadoEn = DateTime.tryParse(creado);
            if (creadoEn == null) continue;
            await db.insert('pedidos_guardados', {
              'id': id,
              'uid': uid,
              'creado_en': creadoEn.millisecondsSinceEpoch,
              'json': fila['json'],
            }, conflictAlgorithm: ConflictAlgorithm.replace);
          }
        }
      },
    );
    return TicketSqliteRepository._(database);
  }

  @override
  Future<void> guardar(Pedido pedido) async {
    final json = jsonEncode(PedidoDto.aJson(pedido));
    try {
      await _database.transaction((tx) async {
        await tx.insert(
          'pedidos_guardados',
          {
            'id': pedido.id,
            'uid': pedido.uid,
            'creado_en': pedido.creadoEn.millisecondsSinceEpoch,
            'json': json,
          },
          conflictAlgorithm: ConflictAlgorithm.replace,
        );
        // Conserva una fila de acceso rápido al último ticket de cada usuario.
        await tx.insert(
          'tickets',
          {'uid': pedido.uid, 'json': json},
          conflictAlgorithm: ConflictAlgorithm.replace,
        );
      });
    } on DatabaseException {
      throw const Falla('base-local');
    }
  }

  @override
  Future<Pedido?> leerUltimo(String uid) async {
    try {
      final filas = await _database.query(
        'pedidos_guardados',
        where: 'uid = ?',
        whereArgs: [uid],
        orderBy: 'creado_en DESC',
        limit: 1,
      );
      if (filas.isNotEmpty) return _desdeJson(filas.first['json']);

      // Compatibilidad con una base local creada por V2 anterior.
      final anterior = await _database.query(
        'tickets',
        where: 'uid = ?',
        whereArgs: [uid],
        limit: 1,
      );
      if (anterior.isEmpty) return null;
      return _desdeJson(anterior.first['json']);
    } on DatabaseException {
      throw const Falla('base-local');
    } on FormatException {
      return null;
    }
  }

  @override
  Future<List<Pedido>> leerTodos(String uid) async {
    try {
      final filas = await _database.query(
        'pedidos_guardados',
        where: 'uid = ?',
        whereArgs: [uid],
        orderBy: 'creado_en DESC',
      );
      if (filas.isNotEmpty) {
        return [for (final fila in filas) _desdeJson(fila['json'])!];
      }

      // Fallback para una base local antigua con una sola fila por usuario.
      final anterior = await _database.query(
        'tickets',
        where: 'uid = ?',
        whereArgs: [uid],
        limit: 1,
      );
      if (anterior.isEmpty) return const [];
      final pedido = _desdeJson(anterior.first['json']);
      return pedido == null ? const [] : [pedido];
    } on DatabaseException {
      throw const Falla('base-local');
    } on FormatException {
      return const [];
    }
  }

  @override
  Future<void> reemplazarTodos(String uid, List<Pedido> pedidos) async {
    try {
      await _database.transaction((tx) async {
        await tx.delete('pedidos_guardados', where: 'uid = ?', whereArgs: [uid]);
        await tx.delete('tickets', where: 'uid = ?', whereArgs: [uid]);

        final ordenados = [...pedidos]
          ..sort((a, b) => b.creadoEn.compareTo(a.creadoEn));
        for (final pedido in ordenados) {
          final json = jsonEncode(PedidoDto.aJson(pedido));
          await tx.insert('pedidos_guardados', {
            'id': pedido.id,
            'uid': pedido.uid,
            'creado_en': pedido.creadoEn.millisecondsSinceEpoch,
            'json': json,
          }, conflictAlgorithm: ConflictAlgorithm.replace);
        }
        if (ordenados.isNotEmpty) {
          await tx.insert(
            'tickets',
            {
              'uid': uid,
              'json': jsonEncode(PedidoDto.aJson(ordenados.first)),
            },
            conflictAlgorithm: ConflictAlgorithm.replace,
          );
        }
      });
    } on DatabaseException {
      throw const Falla('base-local');
    }
  }

  Pedido? _desdeJson(Object? contenido) {
    if (contenido is! String) throw const FormatException('Ticket inválido.');
    final json = jsonDecode(contenido);
    if (json is! Map) throw const FormatException('Ticket inválido.');
    return PedidoDto.desdeJson(Map<String, Object?>.from(json));
  }

  Future<void> cerrar() => _database.close();
}
**/
