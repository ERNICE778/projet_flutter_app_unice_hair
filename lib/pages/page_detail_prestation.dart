import 'package:flutter/material.dart';

import '../modeles/prestation.dart';
import '../theme/couleurs.dart';
import '../theme/styles_texte.dart';
import '../utilitaires/format_date.dart';
import '../widgets/bouton_dore.dart';
import 'page_date_heure.dart';

/// Détail d'une prestation (« iPhone 18 Pro Max - 3 »).
/// La prestation est reçue par le constructeur (passage de données).
class PageDetailPrestation extends StatelessWidget {
  const PageDetailPrestation({super.key, required this.prestation});

  final Prestation prestation;

  @override
  Widget build(BuildContext context) {
    final photos =
        prestation.galerie.isEmpty ? [prestation.image] : prestation.galerie;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.only(left: 8, top: 4),
                child: IconButton(
                  icon: const Icon(Icons.arrow_back, size: 32),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(22, 4, 22, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Bloc gris avec les photos encadrées d'or
                    Container(
                      color: CouleursApp.grisBloc,
                      padding: const EdgeInsets.all(10),
                      child: Column(
                        children: [
                          for (final photo in photos) ...[
                            Container(
                              padding: const EdgeInsets.all(7),
                              color: CouleursApp.or,
                              child: Image.asset(
                                photo,
                                width: double.infinity,
                                height: photos.length == 1 ? 260 : 140,
                                fit: BoxFit.cover,
                                alignment: Alignment.topCenter,
                              ),
                            ),
                            const SizedBox(height: 14),
                          ],
                          _encadreInformations(),
                        ],
                      ),
                    ),
                    const SizedBox(height: 22),
                    Text('Description',
                        style: StylesTexte.normal.copyWith(fontSize: 20)),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: CouleursApp.or,
                        border: Border.all(color: CouleursApp.brun),
                      ),
                      child: Text(prestation.description,
                          style: StylesTexte.normal.copyWith(fontSize: 16)),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(40, 8, 40, 16),
              child: BoutonDore(
                texte: 'Choisir la date et l’heure',
                hauteur: 58,
                largeur: double.infinity,
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => PageDateHeure(prestation: prestation),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Encadré blanc « Informations » (texte brun).
  Widget _encadreInformations() {
    return Container(
      width: double.infinity,
      color: CouleursApp.blanc,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Informations', style: StylesTexte.info),
          const SizedBox(height: 10),
          Text(prestation.nom, style: StylesTexte.info),
          const SizedBox(height: 6),
          Text('Catégorie : ${prestation.categorie.nom}',
              style: StylesTexte.info),
          const SizedBox(height: 6),
          Text('Évaluation  ⭐ ${prestation.note}', style: StylesTexte.info),
          const SizedBox(height: 6),
          Text('Prix: ${prestation.prix}\$', style: StylesTexte.info),
          const SizedBox(height: 6),
          Text('Durée : ${FormatDate.duree(prestation.dureeHeures)}',
              style: StylesTexte.info),
        ],
      ),
    );
  }
}