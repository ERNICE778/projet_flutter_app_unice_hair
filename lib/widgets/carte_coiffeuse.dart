import 'package:flutter/material.dart';

import '../modeles/coiffeuse.dart';
import '../theme/couleurs.dart';
import '../theme/styles_texte.dart';

/// Carte « NOS COIFFEUSES » : photo dans un cadre doré à contour brun,
/// prénom en blanc et pastille ronde de sélection.
class CarteCoiffeuse extends StatelessWidget {
  const CarteCoiffeuse({
    super.key,
    required this.coiffeuse,
    required this.choisie,
    required this.onTap,
  });

  final Coiffeuse coiffeuse;
  final bool choisie;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 150,
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: CouleursApp.blanc,
          border: Border.all(color: CouleursApp.or, width: choisie ? 5 : 3),
          boxShadow: choisie
              ? [BoxShadow(color: CouleursApp.or.withValues(alpha: 0.4), blurRadius: 10)]
              : null,
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: CouleursApp.or,
                border: Border.all(color: CouleursApp.brun, width: 2.5),
              ),
              child: AspectRatio(
                aspectRatio: 120 / 152,
                child: Image.asset(coiffeuse.photo, fit: BoxFit.cover),
              ),
            ),
            const SizedBox(height: 6),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Texte blanc avec un contour doré (ombres décalées)
                Text(
                  coiffeuse.nom,
                  style: StylesTexte.gras.copyWith(
                    fontSize: 17,
                    color: CouleursApp.blanc,
                    shadows: const [
                      Shadow(color: CouleursApp.or, offset: Offset(1, 1)),
                      Shadow(color: CouleursApp.or, offset: Offset(-1, -1)),
                      Shadow(color: CouleursApp.or, offset: Offset(1, -1)),
                      Shadow(color: CouleursApp.or, offset: Offset(-1, 1)),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: choisie ? CouleursApp.brun : CouleursApp.blanc,
                    border: Border.all(color: CouleursApp.or, width: 3.5),
                  ),
                ),
              ],
            ),
            Text(coiffeuse.specialite,
                style: StylesTexte.petit
                    .copyWith(fontSize: 11, color: CouleursApp.brunRose)),
          ],
        ),
      ),
    );
  }
}