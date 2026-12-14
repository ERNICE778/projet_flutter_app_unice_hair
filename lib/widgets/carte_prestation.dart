import 'package:flutter/material.dart';

import '../modeles/prestation.dart';
import '../theme/couleurs.dart';
import '../theme/styles_texte.dart';
import '../utilitaires/format_date.dart';
import 'bouton_pilule.dart';
import 'image_arrondie.dart';

/// Carte d'une prestation sur la page Services : photo arrondie, nom,
/// « Durée 5h/Prix:120$ » et bouton « choisir ».
class CartePrestation extends StatelessWidget {
  const CartePrestation({
    super.key,
    required this.prestation,
    required this.onTap,
  });

  final Prestation prestation;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.fromLTRB(8, 8, 8, 10),
        decoration: BoxDecoration(
          color: CouleursApp.fondCarte,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: CouleursApp.brun, width: 2),
        ),
        child: Column(
          children: [
            Expanded(
              child: ImageArrondie(
                chemin: prestation.image,
                largeur: double.infinity,
                arrondi: 15,
                // Recadrage un peu au-dessus du centre : on voit la coiffure
                alignement: const Alignment(0, -0.3),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              prestation.nom,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: StylesTexte.gras
                  .copyWith(fontSize: 15, color: CouleursApp.texteFonce),
            ),
            const SizedBox(height: 2),
            Text(
              'Durée ${FormatDate.duree(prestation.dureeHeures)}'
              '/Prix:${prestation.prix}\$',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: StylesTexte.petit,
            ),
            const SizedBox(height: 6),
            BoutonPilule(
              texte: 'choisir',
              style: StylePilule.contourBrun,
              hauteur: 28,
              taillePolice: 14,
              onPressed: onTap,
            ),
          ],
        ),
      ),
    );
  }
}