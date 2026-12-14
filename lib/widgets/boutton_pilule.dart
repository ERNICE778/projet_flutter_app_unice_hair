import 'package:flutter/material.dart';

import '../theme/couleurs.dart';
import '../theme/styles_texte.dart';

//Les trois styles de boutons arrondis de la maquette.
enum StylePilule {
  // Fond brun, texte blanc : « Modifier ».
  brun,

  // Fond blanc, contour doré : « Annuler ».
  contourDore,

  // Fond blanc, contour brun épais : « choisir ».
  contourBrun,
}

// Bouton arrondi (forme de pilule).
class BoutonPilule extends StatelessWidget {
  const BoutonPilule({
    super.key,
    required this.texte,
    required this.onPressed,
    this.style = StylePilule.brun,
    this.hauteur = 38,
    this.taillePolice = 15,
  });

  final String texte;

  // null = bouton désactivé (grisé).
  final VoidCallback? onPressed;
  final StylePilule style;
  final double hauteur;
  final double taillePolice;

  @override
  Widget build(BuildContext context) {
    Color fond = CouleursApp.brun;
    Color couleurTexte = CouleursApp.blanc;
    BorderSide contour = BorderSide.none;

    if (style == StylePilule.contourDore) {
      fond = CouleursApp.blanc;
      couleurTexte = CouleursApp.brun;
      contour = const BorderSide(color: CouleursApp.or, width: 1.2);
    } else if (style == StylePilule.contourBrun) {
      fond = CouleursApp.blanc;
      couleurTexte = CouleursApp.noir;
      contour = const BorderSide(color: CouleursApp.brun, width: 2);
    }

    return Opacity(
      opacity: onPressed == null ? 0.4 : 1,
      child: SizedBox(
        height: hauteur,
        child: TextButton(
          onPressed: onPressed,
          style: TextButton.styleFrom(
            backgroundColor: fond,
            disabledBackgroundColor: fond,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            shape: StadiumBorder(side: contour),
          ),
          child: Text(
            texte,
            style: StylesTexte.gras
                .copyWith(color: couleurTexte, fontSize: taillePolice),
          ),
        ),
      ),
    );
  }
}