import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:intl/intl.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'app/supabase_client.dart';
import 'app/config/app_theme.dart';
import 'app/config/app_routes.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    await dotenv.load(fileName: ".env");
  } catch (e) {
    debugPrint("dotenv no cargó: $e");
  }

  // ✅ Inicializa datos de fechas para ES (o el que uses)
  Intl.defaultLocale = 'es';
  await initializeDateFormatting('es');

  await initSupabaseOrDie();
  runApp(const CitasSaludApp());
}

class CitasSaludApp extends StatelessWidget {
  const CitasSaludApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Citas Salud',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,

      // ✅ Soporte de localización
      locale: const Locale('es'),
      supportedLocales: const [
        Locale('es'),
        Locale('en'),
      ],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

      initialRoute: AppRoutes.appointments,
      getPages: AppRoutes.pages,
    );
  }
}
