import 'package:flutter/material.dart';

import '../theme/couleurs.dart';
import '../theme/styles_texte.dart';

//  Bouton doré à contour brun de la maquette
// (« SUIVANT », « CONFIRMER », « Connexion »...).
class BoutonDore extends StatelessWidget {
  const BoutonDore({
    super.key,
    required this.texte,
    required this.onPressed,
    this.largeur,
    this.hauteur = 50,
    this.chargement = false,
    this.icone,
  });

  final String texte;

  /// null = bouton désactivé.
  final VoidCallback? onPressed;
  final double? largeur;
  final double hauteur;

  // Affiche un cercle de chargement à la place du texte.
  final bool chargement;
  final IconData? icone;

  @override
  Widget build(BuildContext context) {
    Widget contenu;
    if (chargement) {
      contenu = const SizedBox(
        width: 22,
        height: 22,
        child: CircularProgressIndicator(strokeWidth: 2.5, color: CouleursApp.brun),
      );
    } else {
      contenu = Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icone != null) ...[
            Icon(icone, size: 20, color: CouleursApp.noir),
            const SizedBox(width: 8),
          ],
          Flexible(
            child: Text(texte,
                textAlign: TextAlign.center, style: StylesTexte.bouton),
          ),
        ],
      );
    }

    return SizedBox(
      width: largeur,
      height: hauteur,
      child: ElevatedButton(
        onPressed: chargement ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: CouleursApp.or,
          disabledBackgroundColor: CouleursApp.or.withValues(alpha: 0.45),
          foregroundColor: CouleursApp.noir,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
            side: const BorderSide(color: CouleursApp.brun, width: 1),
          ),
        ),
        child: contenu,
      ),
    );
  }
}