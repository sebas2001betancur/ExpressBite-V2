import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart';

import 'package:express_bites/app/dependencias.dart';
import 'package:express_bites/app/express_bites_app.dart';
import 'package:express_bites/data/api/clima_api_repository.dart';
import 'package:express_bites/data/firestore/firebase_cuenta_repository.dart';
import 'package:express_bites/data/firestore/firestore_catalogo_repository.dart';
import 'package:express_bites/data/firestore/firestore_pedidos_repository.dart';
import 'package:express_bites/data/local/catalogo_cache.dart';
import 'package:express_bites/data/local/catalogo_inicial.dart';
import 'package:express_bites/data/local/catalogo_sincronizado.dart';
import 'package:express_bites/data/local/ticket_sqlite_repository.dart';
import 'package:express_bites/data/preferencias/preferencias_shared.dart';
import 'package:express_bites/data/seguridad/sesion_segura_storage.dart';
import 'package:express_bites/data/sistema/conectividad_sistema.dart';
import 'package:express_bites/data/sistema/notificador_local.dart';
import 'package:express_bites/firebase_options.dart';
import 'package:express_bites/presentation/providers/dependencies_providers.dart';

/**Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (kIsWeb) databaseFactory = databaseFactoryFfiWeb;
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  final firestore = FirebaseFirestore.instance;
  final notificador = NotificadorLocal();
  await notificador.iniciar();

  final dependencias = Dependencias(
    cuenta: FirebaseCuentaRepository(
      auth: FirebaseAuth.instance,
      firestore: firestore,
      sesionSegura: SesionSeguraStorage(),
    ),
    catalogo: CatalogoSincronizado(
      remoto: FirestoreCatalogoRepository(firestore),
      cache: await CatalogoCacheSqlite.abrir(),
    ),
    pedidos: FirestorePedidosRepository(firestore),
    tickets: await TicketSqliteRepository.abrir(),
    preferencias: PreferenciasShared(),
    clima: ClimaApiRepository(),
    conectividad: ConectividadSistema(),
    notificador: notificador,
    menuInicial: catalogoInicial,
  );

  runApp(
    ProviderScope(
      overrides: [dependenciasProvider.overrideWithValue(dependencias)],
      child: const ExpressBitesApp(),
    ),
  );
}
**/
