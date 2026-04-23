import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/filme_provider.dart';
import 'pages/catalogo_page.dart';

void main() {
  runApp(const CatalogoFilmesApp());
}

class CatalogoFilmesApp extends StatelessWidget {
  const CatalogoFilmesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => FilmeProvider(),
      child: MaterialApp(
        title: 'Catálogo de Filmes',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFFE50914),
            brightness: Brightness.dark,
          ),
          scaffoldBackgroundColor: const Color(0xFF141414),
          appBarTheme: const AppBarTheme(
            backgroundColor: Color(0xFF141414),
            foregroundColor: Colors.white,
            elevation: 0,
            centerTitle: false,
            titleTextStyle: TextStyle(
              fontFamily: 'Georgia',
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              letterSpacing: 0.5,
            ),
          ),
          useMaterial3: true,
        ),
        home: const CatalogoPage(),
      ),
    );
  }
}
