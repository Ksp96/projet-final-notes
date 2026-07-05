import 'package:flutter/material.dart';
import 'views/connexion_interface.dart';

void main() {
  runApp(const MonApplication());
}

/// Widget principal de l'application de prise de notes.
class MonApplication extends StatelessWidget {
  const MonApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mes Notes',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      // L'écran de connexion est le premier écran affiché.
      home: const ConnexionInterface(),
    );
  }
}
