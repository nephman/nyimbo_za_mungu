import 'package:flutter/material.dart';


class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mes favoris')),
      body: const Center(
        child: Text(
          "Aucun favori pour le moment.\n\n"
              "Quand vous verrez une icône cœur sur une chanson, touchez-la pour l'ajouter ici.",
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
