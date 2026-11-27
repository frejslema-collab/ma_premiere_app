
import 'package:flutter/material.dart';
import 'anime_page.dart';
import 'login_page.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [

          // En-tête du menu avec photo de profil
          const DrawerHeader(
            child: Center(
              child: CircleAvatar(
                radius: 50,
                backgroundImage: AssetImage(
                  'assets/images/avatar1.png',
                ),
              ),
            ),
          ),

          // Option Accueil
          ListTile(
            leading: const Icon(
              Icons.home,
              color: Colors.lightGreen,
            ),
            title: const Text('Accueil'),
            onTap: () => Navigator.pop(context),
          ),

          // Option Animé
          ListTile(
            leading: const Icon(
              Icons.movie,
              color: Colors.lightGreen,
            ),
            title: const Text('Animé'),
            onTap: () {
              Navigator.pop(context);

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AnimePage(),
                ),
              );
            },
          ),

          // Séparateur
          const Divider(),

          // Option Déconnexion
          ListTile(
            leading: const Icon(
              Icons.logout,
              color: Colors.red,
            ),
            title: const Text('Déconnexion'),
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => const LoginPage(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
