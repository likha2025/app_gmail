import 'package:flutter/material.dart';
import 'drawer_gmail.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Menu Gmail',
      theme: ThemeData(
        // Couleur de fond globale
        scaffoldBackgroundColor: Colors.white,
        // Style de l'AppBar
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black, // texte et icônes
          elevation: 1, // petite ombre
        ),
        // Couleur principale pour widgets qui utilisent primaryColor
        primaryColor: Colors.blue,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Ma page Gmail")),
      drawer: const GmailDrawer(), // Le menu latéral
      body: const Center(child: Text("Contenu principal")),
    );
  }
}
