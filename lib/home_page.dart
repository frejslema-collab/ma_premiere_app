
import 'package:flutter/material.dart';
import 'my_drawer.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const MyDrawer(),

      appBar: AppBar(
        title: const Text('Accueil'),
      ),

      body: Center(
        child: Text(
          "Page d'Accueil",
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),
    );
  }
}

/*
QUESTIONS DU TP :

1.Navigator.push ouvre une nouvelle page en conservant
la page précédente.
Navigator.pushReplacement remplace la page actuelle.

2. Pour fermer le Drawer avant d'ouvrir la page Animé.

3.Parce que la page Animé est ouverte avec Navigator.push.
La page Accueil a remplacé LoginPage avec
Navigator.pushReplacement.
*/
