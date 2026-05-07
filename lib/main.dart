import 'package:flutter/material.dart';

import 'models/recipe.dart';
import 'pages/beranda_page.dart';
import 'pages/home_page.dart';
import 'pages/lihat_resep_page.dart';
import 'pages/login_page.dart';
import 'pages/profil_page.dart';
import 'pages/simpan_resep_page.dart';
import 'pages/simpanan_menu_page.dart';

void main() {
  runApp(const ResepNusantaraApp());
}

class ResepNusantaraApp extends StatelessWidget {
  const ResepNusantaraApp({super.key});

  @override
  Widget build(BuildContext context) {
    const seed = Color(0xFFD86D22);
    const surface = Color(0xFFFFF7EF);
    const text = Color(0xFF241D18);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Resep Nusantara',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: seed),
        scaffoldBackgroundColor: surface,
        appBarTheme: const AppBarTheme(
          centerTitle: false,
          backgroundColor: surface,
          foregroundColor: text,
          elevation: 0,
          titleTextStyle: TextStyle(
            color: text,
            fontSize: 22,
            fontWeight: FontWeight.w800,
          ),
        ),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 0,
          surfaceTintColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (_) => const HomePage(),
        '/login': (_) => const LoginPage(),
        '/beranda': (_) => const BerandaPage(),
        '/simpan-resep': (_) => const SimpanResepPage(),
        '/simpanan-menu': (_) => const SimpananMenuPage(),
        '/profil': (_) => const ProfilPage(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == '/lihat-resep') {
          final recipe = settings.arguments as Recipe;
          return MaterialPageRoute(
            builder: (_) => LihatResepPage(recipe: recipe),
          );
        }
        return null;
      },
    );
  }
}
