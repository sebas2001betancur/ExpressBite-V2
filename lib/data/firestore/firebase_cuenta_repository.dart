import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:express_bites/domain/entities/rol.dart';
import 'package:express_bites/domain/entities/usuario.dart';
import 'package:express_bites/domain/failures/falla.dart';
import 'package:express_bites/domain/repositories/cuenta_repository.dart';
import 'package:express_bites/domain/repositories/sesion_segura.dart';

/// Cuenta con Firebase Authentication. El rol vive en `usuarios/{uid}`; sin
/// conexión se recupera la última sesión conocida del almacenamiento seguro.
/**class FirebaseCuentaRepository implements CuentaRepository {
  factory FirebaseCuentaRepository({
    required FirebaseAuth auth,
    required FirebaseFirestore firestore,
    required SesionSegura sesionSegura,
  }) {
    return FirebaseCuentaRepository._(
      auth,
      firestore.collection('usuarios'),
      sesionSegura,
    );
  }

  FirebaseCuentaRepository._(this._auth, this._usuarios, this._segura);

  final FirebaseAuth _auth;
  final CollectionReference<Map<String, dynamic>> _usuarios;
  final SesionSegura _segura;

  // authStateChanges puede emitir antes de que termine de crearse el perfil.
  // Se conserva el rol elegido durante el registro para no abrir la pantalla
  // del cliente por una carrera de sincronización.
  Rol? _rolDeRegistro;

  @override
  Stream<Usuario?> sesion() {
    return _auth.authStateChanges().asyncMap((user) async {
      if (user == null) {
        await _segura.borrar();
        return null;
      }

      final rolPendiente = _rolDeRegistro;
      if (rolPendiente != null) {
        final usuario = Usuario(
          uid: user.uid,
          correo: user.email ?? '',
          rol: rolPendiente,
        );
        await _segura.guardar(usuario);
        return usuario;
      }

      try {
        final documento = await _usuarios.doc(user.uid).get();
        final datos = documento.data();
        final rolTexto = datos?['rol'];

        print('========== VALIDACIÓN DE SESIÓN ==========');
        print('UID AUTH: ${user.uid}');
        print('DOCUMENTO EXISTE: ${documento.exists}');
        print('ROL FIRESTORE: $rolTexto');
        print('==========================================');

        // No permitir sesiones con perfiles inexistentes.
        if (!documento.exists) {
          throw const Falla('rol-no-disponible');
        }

        // No asignar automáticamente el rol de cliente.
        if (rolTexto != 'cliente' && rolTexto != 'personal') {
          throw const Falla('rol-no-disponible');
        }

        final usuario = Usuario(
          uid: user.uid,
          correo: user.email ?? '',
          rol: Rol.desdeTexto(rolTexto as String),
        );

        await _segura.guardar(usuario);

        return usuario;
      } on FirebaseException catch (error) {
        print('ERROR CONSULTANDO PERFIL: ${error.code}');

        final guardado = await _segura.leer();

        if (guardado != null && guardado.uid == user.uid) {
          return guardado;
        }

        throw const Falla('rol-no-disponible');
      }
    });
  }

  @override
  Future<void> registrar(String correo, String clave, Rol rol) async {
    _rolDeRegistro = rol;
    try {
      final credencial = await _auth.createUserWithEmailAndPassword(
        email: correo,
        password: clave,
      );
      // El rol elegido queda disponible para la sesión mientras se crea el perfil.
      await _usuarios.doc(credencial.user!.uid).set({
        'correo': correo,
        'rol': rol.name,
      });
    } on FirebaseException catch (error) {
      throw Falla(error.code);
    } finally {
      _rolDeRegistro = null;
    }
  }

  @override
  Future<void> iniciar(String correo, String clave) async {
    try {
      await _auth.signInWithEmailAndPassword(email: correo, password: clave);
    } on FirebaseException catch (error) {
      throw Falla(error.code);
    }
  }

  @override
  Future<void> salir() async {
    try {
      await _auth.signOut();
      await _segura.borrar();
    } on FirebaseException catch (error) {
      throw Falla(error.code);
    }
  }
}**/
