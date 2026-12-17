// Importe les widgets de Flutter
import 'package:flutter/material.dart';

// La page des produits (version provisoire, complétée à E4)
class ProduitsPage extends StatelessWidget {
  // Constructeur de la page
  const ProduitsPage({super.key});

  // build : décrit ce que la page affiche
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Titre de la page ; la flèche retour apparaît seule (ouverte avec push)
      appBar: AppBar(title: const Text('Produits')),
      // Contenu provisoire
      body: const Center(child: Text('La liste des produits arrive à E4')),
    );
  }
}