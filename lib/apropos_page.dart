// Importe les widgets de Flutter
import 'package:flutter/material.dart';

// La page À propos 
// StatelessWidget : elle affiche des informations fixes, qui ne changent jamais

class AProposPage extends StatelessWidget {
  // Constructeur de la page
  const AProposPage({super.key});

  // build : décrit ce que la page affiche
  @override
  Widget build(BuildContext context) {
    // Scaffold : la structure de la page
    return Scaffold(
      // AppBar : la barre du haut de la page
      appBar: AppBar(title: const Text('À propos')),
      // Contenu 
      body:  Center(
        // Column : affiche les widgets verticalement
        child:Column(
          // Centrer les widgets verticalement
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
           const CircleAvatar(
            //rayon du cercle
            radius : 70 ,
            backgroundImage: AssetImage('assets/avatar.png'),
           ),
           // Espace vertical
           const SizedBox(height: 24),
           // Card : une carte avec un peu d'ombre
            Card(
              // elevation : la hauteur de l'ombre (plus grand = ombre plus marquée)
              elevation: 4,
              // Padding : marge à l'intérieur de la carte, autour du texte
              child: Padding(
                padding: const EdgeInsets.all(24),
                // Column : les textes les uns sous les autres
                child: const Column(
                  // min : la colonne prend juste la hauteur de son contenu
                  // (sinon elle prendrait toute la hauteur de l'écran)
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Nom et prénom
                    Text(
                      'Bellarej Chaima',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF659287),
                      ),
                    ),
                    // Petit espace
                    SizedBox(height: 8),
                    // Le groupe,
                    Text(
                      '3ème année GL groupe A',
                      style: TextStyle(fontSize: 18, color: Colors.grey),
                    ),
                    // Petit espace
                    SizedBox(height: 8),
                    Text(
                      'EPI Digital School',
                      style: TextStyle(
                        fontSize: 16,
                        // fontStyle : italic = texte penché
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
    )
    );
  }
}