import 'package:flutter/material.dart';

import '../theme/styles_texte.dart';

// En-tête des pages secondaires : flèche retour à gauche et titre
// centré en majuscules (ex. « DATE & HEURE »).
class EntetePage extends StatelessWidget {
  const EntetePage({super.key, required this.titre});

  final String titre;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 8, 8, 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back, size: 30),
            // Retire la page actuelle de la pile (pop)
            onPressed: () => Navigator.pop(context),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Text(titre,
                  textAlign: TextAlign.center, style: StylesTexte.titrePage),
            ),
          ),
          const SizedBox(width: 48),
        ],
      ),
    );
  }
}