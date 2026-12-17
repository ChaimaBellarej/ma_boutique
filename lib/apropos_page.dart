// Importe les widgets de Flutter
import 'package:flutter/material.dart';

// La page À propos (version provisoire, complétée à E3)
class AProposPage extends StatelessWidget {
  // Constructeur de la page
  const AProposPage({super.key});

  // build : décrit ce que la page affiche
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Titre de la page
      appBar: AppBar(title: const Text('À propos')),
      // Contenu provisoire
      body: const Center(child: Text('La page À propos arrive à E3')),
    );
  }
}