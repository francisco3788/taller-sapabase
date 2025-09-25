import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Inicializa Supabase y garantiza que haya una sesión (anónima si no existe).
Future<void> initSupabaseOrDie() async {
  final url = dotenv.env['SUPABASE_URL'];
  final anonKey = dotenv.env['SUPABASE_ANON_KEY'];

  if (url == null || url.isEmpty || anonKey == null || anonKey.isEmpty) {
    throw Exception(
      'Faltan SUPABASE_URL o SUPABASE_ANON_KEY en .env '
      '(y recuerda declararlo en pubspec.yaml -> assets: - .env).',
    );
  }

  await Supabase.initialize(url: url, anonKey: anonKey);
  // ignore: avoid_print
  print('✅ Supabase inicializado con $url');

  await _ensureAnonymousSession();
}

/// Cliente global cómodo.
SupabaseClient get sclient => Supabase.instance.client;

/// Intenta iniciar sesión anónima si no hay una sesión activa.
/// Asegúrate de tener habilitado "Anonymous Sign-in" en Supabase:
/// Auth → Providers → Anonymous.
Future<void> _ensureAnonymousSession() async {
  final auth = sclient.auth;

  if (auth.currentSession == null) {
    try {
      await auth.signInAnonymously();
      // ignore: avoid_print
      print('🟢 Sesión anónima OK: ${auth.currentUser?.id}');
    } catch (e) {
      // No tiramos la app: solo avisamos y dejamos que el repo lo maneje.
      // ignore: avoid_print
      print('⚠️ Error creando sesión anónima: $e');
    }
  }
}

/// UID actual o null (útil para flows que no deben crashear).
String? getCurrentUidOrNull() => sclient.auth.currentUser?.id;

/// UID actual o lanza un StateError (útil en repos donde es obligatorio).
String getCurrentUidOrThrow() {
  final uid = getCurrentUidOrNull();
  if (uid == null) {
    throw StateError('No hay usuario autenticado (habilita sesión anónima o inicia sesión).');
  }
  return uid;
}
