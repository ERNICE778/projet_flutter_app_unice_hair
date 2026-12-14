import 'package:flutter/material.dart';

import '../modeles/categorie.dart';
import '../services/catalogue.dart';
import '../theme/couleurs.dart';
import '../theme/styles_texte.dart';
import '../widgets/carte_prestation.dart';
import 'page_detail_prestation.dart';

/// Page « NOS PRESTATIONS & SERVICES » (« iPhone 18 Pro Max - 2 »).
/// Onglets Tout (72) / Tresses (24) / Perruques (24) / Soins (24).
class PageServices extends StatefulWidget {
  const PageServices({
    super.key,
    this.categorieDepart,
    this.rechercheDepart = '',
  });

  final Categorie? categorieDepart;
  final String rechercheDepart;

  @override
  State<PageServices> createState() => _PageServicesState();
}

class _PageServicesState extends State<PageServices> {
  Categorie? _categorie; // null = onglet « Tout »
  String _recherche = '';

  @override
  void initState() {
    super.initState();
    _categorie = widget.categorieDepart;
    _recherche = widget.rechercheDepart;
  }

  @override
  Widget build(BuildContext context) {
    final prestations = Catalogue.rechercher(_recherche, categorie: _categorie);
    final pluriel = prestations.length > 1 ? 's' : '';

    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 4),
            child: Column(
              children: [
                Text(
                  'NOS PRESTATIONS\n&\nSERVICES',
                  textAlign: TextAlign.center,
                  style: StylesTexte.titrePage.copyWith(
                    fontSize: 24,
                    fontWeight: FontWeight.w400,
                    height: 1.25,
                  ),
                ),
                const SizedBox(height: 18),
                _onglets(),
                if (_recherche.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  InputChip(
                    label: Text('Recherche : « $_recherche »'),
                    backgroundColor: CouleursApp.orClair,
                    side: const BorderSide(color: CouleursApp.or),
                    onDeleted: () => setState(() => _recherche = ''),
                  ),
                ],
                const SizedBox(height: 6),
                Text('${prestations.length} prestation$pluriel',
                    style: StylesTexte.petit
                        .copyWith(color: CouleursApp.brunRose)),
              ],
            ),
          ),
          Expanded(
            child: prestations.isEmpty
                ? const Center(
                    child: Text(
                        'Aucune prestation ne correspond à votre recherche.',
                        style: StylesTexte.normal),
                  )
                // GridView.builder : les cartes sont construites à la
                // demande, idéal pour une grande liste (72 prestations).
                : GridView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                    itemCount: prestations.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisExtent: 300,
                      mainAxisSpacing: 16,
                      crossAxisSpacing: 14,
                    ),
                    itemBuilder: (context, index) {
                      return CartePrestation(
                        prestation: prestations[index],
                        // On passe la prestation au constructeur de la page
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => PageDetailPrestation(
                                prestation: prestations[index]),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  /// Onglets en gras, soulignés quand ils sont actifs.
  Widget _onglets() {
    final List<Categorie?> categories = [null, ...Categorie.toutes];
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        for (final categorie in categories)
          GestureDetector(
            onTap: () => setState(() => _categorie = categorie),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
              child: Column(
                children: [
                  Text(categorie?.nom ?? 'Tout',
                      style: StylesTexte.gras.copyWith(fontSize: 17)),
                  const SizedBox(height: 3),
                  Container(
                    height: 3,
                    width: categorie == _categorie ? 40 : 0,
                    color: CouleursApp.noir,
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}