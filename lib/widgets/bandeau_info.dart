import 'package:flutter/material.dart';

import '../theme/couleurs.dart';
import '../theme/styles_texte.dart';

/// Encadré doré arrondi avec une icône, ex. « Vous avez jusqu'à trois
/// jours avant votre rendez-vous pour le modifier ou l'annuler. »
class BandeauInfo extends StatelessWidget {
  const BandeauInfo({
    super.key,
    required this.texte,
    this.icone = Icons.info_outline,
  });

  final String texte;
  final IconData icone;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: CouleursApp.or,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Icon(icone, color: CouleursApp.brun),
          const SizedBox(width: 10),
          Expanded(
            child: Text(texte, style: StylesTexte.gras.copyWith(fontSize: 14)),
          ),
        ],
      ),
    );
  }
}