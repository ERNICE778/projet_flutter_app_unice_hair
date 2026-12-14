import 'package:flutter/material.dart';

import '../theme/couleurs.dart';
import '../theme/styles_texte.dart';

// Créneau horaire (« 9:00 », « 12:00 », « 14:00 ») : rectangle à contour
// brun, doré quand il est choisi, barré quand il est complet.
class CreneauHoraire extends StatelessWidget {
  const CreneauHoraire({
    super.key,
    required this.texte,
    required this.choisi,
    required this.disponible,
    required this.onTap,
  });

  final String texte;
  final bool choisi;
  final bool disponible;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    Color fond = CouleursApp.blanc;
    if (choisi) {
      fond = CouleursApp.or;
    } else if (!disponible) {
      fond = CouleursApp.fondCarte;
    }

    return GestureDetector(
      onTap: disponible ? onTap : null,
      child: Container(
        width: 92,
        height: 34,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: fond,
          borderRadius: BorderRadius.circular(5),
          border: Border.all(
            color: disponible ? CouleursApp.brun : Colors.black26,
            width: 2.5,
          ),
        ),
        child: Text(
          texte,
          style: StylesTexte.gras.copyWith(
            fontSize: 16,
            color: disponible ? CouleursApp.noir : Colors.black38,
            decoration: disponible ? null : TextDecoration.lineThrough,
          ),
        ),
      ),
    );
  }
}