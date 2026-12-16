import 'package:firebase_auth/firebase_auth.dart';

// 'Mi estudio': sección privada para probar lecciones nuevas.
//
// ⚠️ Esto SOLO oculta la interfaz. No protege contenido de pago: las lecciones
// de lab/ van dentro del bundle web público y cualquiera puede leerlas ahí.

/// Correos (en minúsculas) que ven la pestaña 'Estudio'. Vive en el código,
/// no en Firestore.
const kLabEmails = <String>['lobatajunior09@gmail.com'];

/// Id de la sección: el progreso va a users/{uid}/progress/lab.
const kLabSectionId = 'lab';

/// true solo para un usuario con cuenta (no invitado ni anónimo) cuyo correo,
/// en minúsculas, esté en [kLabEmails].
bool isLabUser(User? user) {
  if (user == null || user.isAnonymous) return false;
  final email = user.email?.trim().toLowerCase();
  if (email == null || email.isEmpty) return false;
  return kLabEmails.contains(email);
}
