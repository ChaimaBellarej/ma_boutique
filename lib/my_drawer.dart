import 'package:flutter/material.dart';
// mles pages que l'on peut ouvrir depuis le menu 
import 'produits_page.dart';
import 'apropos_page.dart';
import 'login_page.dart';
import 'home_page.dart';
// Le tiroir (menu latéral)
// StatelessWidget : il ne garde rien qui change
class MyDrawer extends StatelessWidget {
  // Constructeur du tiroir
  const MyDrawer({super.key});
  // build : décrit ce que le tiroir affiche
  @override
  Widget build(BuildContext context) {
    // Nom PROVISOIRE  final nom = prefs.getString('nom') ?? '';
    final nom = 'Chaima';
    // Drawer : le panneau qui glisse depuis la gauche
    return Drawer(
      // ListView : une liste verticale qui peut défiler
      child: ListView(
        children: [
          // DrawerHeader : l'en-tête du tiroir
          DrawerHeader(
            // Fond de l'en-tête 
            decoration: const BoxDecoration(
              color: Color(0xFFB1C29E),
            ),
          // L'image et le nom, l'un sous l'autre
          child : Column (children: [
            // CircleAvatar : une image ronde
            const CircleAvatar(
              //rayon
              radius: 40,
              // L'image locale déclarée dans pubspec.yaml
              backgroundImage: AssetImage('assets/avatar.png'),
            ),
            // Petit espace entre l'image et le nom
                const SizedBox(height: 8),
            // Le nom de l'utilisateur
            Text(
              nom,
              // Style : plus grand et en gras
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
          ),
          ),
          //entréé acceuil
          ListTile(
            // L'icône de l'entrée
            leading: const Icon(Icons.home,color :Color(0xFF659287)),
            // Le texte de l'entrée
            title: const Text('Accueil'),
            // On est déjà sur l'accueil : pop ferme seulement le tiroir
            onTap: () {
              // Fermer le tiroir
              Navigator.pop(context);
              
            },
          ),
          //entréé produits
          ListTile ( 
            //l'icone des produits
            leading: const Icon(Icons.shopping_bag,color :Color(0xFF659287)),
            //le texte de l'entrée
            title: const Text('Produits'),  
          // Quand on appuie sur l'entrée, on ouvre la page des produits
            onTap: () {
              // Fermer le tiroir
              Navigator.pop(context);
              // Ouvrir la page des produits par-dessus l'accueil
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ProduitsPage()),
              );
            },
          ),
          //entrée à propos
          ListTile(
            // L'icône info apropos
            leading: const Icon(Icons.info,color :Color(0xFF659287)),
            // Le texte de l'entrée
            title: const Text('À propos'),
            // Quand on appuie sur l'entrée, on ouvre la page À propos
            onTap: () {
              // Fermer le tiroir
              Navigator.pop(context);
              // Ouvrir la page À propos par-dessus l'accueil
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AProposPage()),
              );
            },
          ),
          // Une ligne de séparation
          const Divider(),
          //entrée déconnexion
          ListTile(
            // L'icône de déconnexion
            leading: const Icon(Icons.logout, color: Color.fromARGB(255, 194, 19, 19)),
            // Le texte de l'entrée
            title: const Text('Déconnexion'),
            // Quand on appuie sur l'entrée, on revient à la page de connexion
            onTap: () {
              // Fermer le tiroir
              Navigator.pop(context);
              // à E6, on effacera ici la mémoire.
              // 2. Remplace l'accueil par la connexion : pas de retour possible
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const LoginPage()),
              );
            },
          ),
        ],
      ),
    );
  }
}