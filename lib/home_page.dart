//importer les widgets de Flutter
import 'package:flutter/material.dart';
//importer la page produits pour pouvoir y accéder via le bouton "Produits"
import 'produits_page.dart';
import 'my_drawer.dart';
// La page d'accueil
// StatelessWidget : elle affiche des données qui ne changent pas pendant qu'on la regarde
class HomePage extends StatelessWidget {
  // constructeur de la page
  const HomePage({super.key});

  // build : décrit ce que la page affiche
  @override
  Widget build(BuildContext context) {
    // Nom PROVISOIRE apres final nom = prefs.getString('nom') ?? '';
    final nom = 'Chaima';
    // Scaffold : la structure de la page
    return Scaffold(
      // Le tiroir (menu latéral)
      drawer: const MyDrawer(),
      // La barre du haut avec le titre demandé par l'énoncé
      appBar: AppBar(
        title: const Text('Ma Boutique'),
      ),
      // Center : centre son enfant au milieu de la page
      body: Center(
        // Column : les éléments les uns sous les autres
        child: Column(
          // Centrer les enfants verticalement
          mainAxisAlignment: MainAxisAlignment.center,
          // Les enfants de la colonne, entre crochets
          children: [
            //image accueil
            Image.asset('assets/accueil.png', width: 300),
            // Espace entre l'image et le message
            const SizedBox(height: 24),
            // Le texte de bienvenue avec le nom de l'utilisateur
            Text(
              'Bonjour, $nom !',
              //style
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            // Un espace vide de 8 pixels
            const SizedBox(height: 8),
            // Le sous-titre en gris
            const Text(
              'Découvrez nos produits',
              style: TextStyle(color: Colors.grey),
            ),
            // Espace avant le bouton
            const SizedBox(height: 32),
            // Le bouton pour aller à la page des produits

            // ElevatedButton.icon : un bouton avec une icône et du texte
            // au lieu de ElevatedButton : un bouton avec juste du texte
            //au lieu de child : Text('Voir les produits'), on met icon et label
            ElevatedButton.icon(
              onPressed: () {
                // Quand on appuie sur le bouton, on ouvre la page des produits
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ProduitsPage()),
                );
              },
              // style :
              style: ElevatedButton.styleFrom(
                
                backgroundColor: const Color(0xFFDEAA79),
                // Texte en blanc
                foregroundColor: Colors.white,
              ),
              // icon
              icon: const Icon(Icons.shopping_cart),
              // Le texte du bouton
              label: const Text('Voir les produits'),
            ),
          ],
        ),
      ),
    );
  }
}