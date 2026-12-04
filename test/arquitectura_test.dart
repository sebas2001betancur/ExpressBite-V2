import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

Iterable<File> _archivos(String carpeta) {
  return Directory(carpeta)
      .listSync(recursive: true)
      .whereType<File>()
      .where((archivo) => archivo.path.endsWith('.dart'));
}

void main() {
  const prohibidosEnDominio = [
    'package:flutter/',
    'package:cloud_firestore/',
    'package:firebase_',
    'package:sqflite/',
    'package:http/',
    'package:shared_preferences/',
    'package:flutter_secure_storage/',
    'package:flutter_local_notifications/',
    'package:express_bites/data/',
    'package:express_bites/presentation/',
  ];

  test('el dominio no depende de Flutter ni de infraestructura', () {
    final archivos = _archivos('lib/domain');
    expect(archivos, isNotEmpty);

    for (final archivo in archivos) {
      final contenido = archivo.readAsStringSync();
      for (final prohibido in prohibidosEnDominio) {
        expect(contenido, isNot(contains(prohibido)), reason: archivo.path);
      }
    }
  });

  test('presentación no importa implementaciones de datos ni paquetes', () {
    const prohibidos = [
      'package:express_bites/data/',
      'package:cloud_firestore/',
      'package:firebase_',
      'package:sqflite/',
      'package:http/',
      'package:shared_preferences/',
      'package:flutter_secure_storage/',
      'package:flutter_local_notifications/',
    ];
    final archivos = _archivos('lib/presentation');
    expect(archivos, isNotEmpty);

    for (final archivo in archivos) {
      final contenido = archivo.readAsStringSync();
      for (final prohibido in prohibidos) {
        expect(contenido, isNot(contains(prohibido)), reason: archivo.path);
      }
    }
  });

  test('la presentación administra el estado con Riverpod Notifier', () {
    final archivos = _archivos('lib/presentation').toList();
    final contenidos = archivos
        .map((archivo) => archivo.readAsStringSync())
        .join('\n');

    expect(
      contenidos,
      contains('package:flutter_riverpod/flutter_riverpod.dart'),
    );
    expect(contenidos, contains('extends Notifier<'));
    expect(contenidos, isNot(contains('extends ChangeNotifier')));
    expect(contenidos, isNot(contains('ListenableBuilder')));

    final pubspec = File('pubspec.yaml').readAsStringSync();
    expect(pubspec, contains('flutter_riverpod: 3.5.0'));
  });
}
