//importer les widgets de Flutter
import 'package:flutter/material.dart';

import 'home_page.dart';

//Un StatefulWidget est composé de deux classes le widget et son état
class LoginPage extends StatefulWidget {
  // constructeur de la page
  const LoginPage({super.key});
  //creation de l'état du widget LoginPage
  @override
  State<LoginPage> createState() => _LoginPageState();
}
// il gardera l'état du widget LoginPage
class _LoginPageState extends State<LoginPage> {
  // Déclaré ici, pas dans build, pour ne pas être recréé à chaque fois que la page se redessine
  // Contrôleur du champ « Nom d'utilisateur » : donne accès au texte tapé
  final nomController = TextEditingController();
  // Contrôleur du champ « Mot de passe »
  final motDePasseController = TextEditingController();
  //build : dessine la page
  @override
  Widget build(BuildContext context) {
    //scaffold : structure de la page avec AppBar, body, drawer ...
    return Scaffold(
      // La barre du haut
      appBar: AppBar(
        // Le titre de la barre
        title: const Text('Connexion'),
      ),
      // SingleChildScrollView : la page peut défiler si l'écran est petit
      // ou si le clavier s'ouvre
      // Le contenu de la page :
      body: SingleChildScrollView(
        // Marge de 24 pixels tout autour du contenu
        padding: const EdgeInsets.all(24),
        // Column : place ses enfants les uns sous les autres verticalement.

        child: Column(
          // children : la liste des widgets de la colonne, entre crochets
          children: [
            // Le logo de la boutique
            Image.asset('assets/logo.png', width: 150),
            // espace vide de 16 pixels entre deux widgets
            const SizedBox(height: 16),
            // Le titre de l'application
            const Text(
              'Ma Boutique',
              // Style : grand, en gras
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Color(0xFF659287),
              ),
            ),
            // Le sous-titre gris
            const Text(
              'Connectez-vous pour continuer',
              style: TextStyle(color: Colors.grey),
            ),
            // espace plus grand avant les champs
            const SizedBox(height: 32),
            // Champ « Nom d'utilisateur »
            TextField(
              // relie le champ à son contrôleur pour lire le texte plus tard
              controller: nomController,
              // L'apparence du champ
              decoration: const InputDecoration(
                // Le texte affiché dans le champ ;
                labelText: "Nom d'utilisateur",
                // Petite icône de personne au début
                prefixIcon: Icon(Icons.person),
                // Un cadre autour du champ
                border: OutlineInputBorder(),
              ),
            ),
            // Espace de 16 pixels
            const SizedBox(height: 16),
            // Champ « Mot de passe »
            TextField(
              // Relie le champ à son contrôleur
              controller: motDePasseController,
              // Cache le texte tapé / sécurité
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Mot de passe',
                // Petite icône de cadenas
                prefixIcon: Icon(Icons.lock),
                // Un cadre autour du champ
                border: OutlineInputBorder(),
              ),
            ),
            // Espace avant le bouton
            const SizedBox(height: 32),
            // Bouton « Se connecter »
            ElevatedButton(
              // action au clic
              onPressed: () {
                if (nomController.text.isEmpty ||
                    motDePasseController.text.isEmpty) {
                  // Si un des champs est vide, on affiche un message d'erreur
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Remplissez tous les champs'),
                      backgroundColor: Colors.red,
                    ),
                  );
                } else {
                  // Sinon, on passe à la page d'accueil
                  // pushReplacement : remplace la connexion par l'accueil,
                   ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Bienvenue, ${nomController.text} !'),
                      backgroundColor: const Color.fromARGB(255, 23, 164, 66),
                    ),
                  );
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      // builder : construit la page à ouvrir
                      builder: (context) => const HomePage()),
                  );
                }
              },
              // Style du bouton
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFDEAA79),
                foregroundColor: Colors.white,
              ),
              // Le texte du bouton
              child: const Text('Se connecter'),
            ),
          ],
        ),
      ),
    );
  }
}
