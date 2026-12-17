import 'package:flutter/material.dart';
import 'login_page.dart';

void main () {

runApp(const MyApp());

}

class MyApp extends StatelessWidget {

  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, //enleve le bandeau debug
      title: 'Ma Boutique', //nom de l'application affiché chrom
      theme: ThemeData( //theme commun choisi pour l'application
        //police Fredoka dééclarée dans pubspec.yaml sous font
        fontFamily: 'Fredoka',
        // Couleur de bas
        colorSchemeSeed: const Color(0xFF659287),
        //commun les AppBar=
        appBarTheme: const AppBarTheme(
          // Fond de l'AppBar =
          backgroundColor: Color(0xFF659287),
          // Texte et icônes de l'AppBar 
          foregroundColor: Colors.white,
      ),
      ),
      home: const LoginPage(),
    );
  }
}