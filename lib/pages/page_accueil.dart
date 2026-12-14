import 'package:flutter/material.dart';

import '../constantes/infos_salon.dart';
import '../modeles/categorie.dart';
import '../services/catalogue.dart';
import '../services/service_compte.dart';
import '../services/service_rendez_vous.dart';
import '../theme/couleurs.dart';
import '../theme/styles_texte.dart';
import '../utilitaires/format_date.dart';
import '../widgets/logo_unice.dart';

/// Page d'accueil (« iPhone 18 Pro Max - 1 » du Figma).
class PageAccueil extends StatefulWidget {
  const PageAccueil({
    super.key,
    required this.ouvrirServices,
    required this.ouvrirRendezVous,
  });

  /// Ouvre l'onglet Services (avec une catégorie ou une recherche).
  final void Function(Categorie? categorie, String recherche) ouvrirServices;

  /// Ouvre l'onglet RDV.
  final VoidCallback ouvrirRendezVous;

  @override
  State<PageAccueil> createState() => _PageAccueilState();
}

class _PageAccueilState extends State<PageAccueil> {
  final _recherche = TextEditingController();

  @override
  void dispose() {
    _recherche.dispose();
    super.dispose();
  }

  void _rechercher() {
    FocusScope.of(context).unfocus(); // ferme le clavier
    widget.ouvrirServices(null, _recherche.text);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(22, 16, 22, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Center(child: LogoUnice(largeur: 230)),
            const SizedBox(height: 6),
            Text(
              InfosSalon.slogan,
              textAlign: TextAlign.center,
              style: StylesTexte.normal.copyWith(
                fontStyle: FontStyle.italic,
                fontSize: 17,
                color: CouleursApp.texteFonce,
              ),
            ),
            const SizedBox(height: 22),
            _barreRecherche(),
            const SizedBox(height: 22),
            _banniereReservation(),
            _prochainRendezVous(),
            const SizedBox(height: 26),
            const Text('Nos Prestations',
                textAlign: TextAlign.center, style: StylesTexte.titreSection),
            const SizedBox(height: 14),
            Row(
              children: [
                for (var i = 0; i < Categorie.toutes.length; i++) ...[
                  Expanded(child: _carteCategorie(Categorie.toutes[i])),
                  if (i < Categorie.toutes.length - 1) const SizedBox(width: 10),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// Barre « Rechercher un soin .... » avec séparateur et loupe.
  Widget _barreRecherche() {
    return Container(
      height: 50,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: CouleursApp.or, width: 2.5),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _recherche,
              textInputAction: TextInputAction.search,
              onSubmitted: (_) => _rechercher(),
              style: StylesTexte.normal,
              decoration: const InputDecoration(
                hintText: 'Rechercher un soin ....',
                hintStyle: TextStyle(color: CouleursApp.noir, fontSize: 16),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(horizontal: 18),
              ),
            ),
          ),
          Container(width: 1.5, height: 50, color: CouleursApp.noir),
          IconButton(
            onPressed: _rechercher,
            icon: const Icon(Icons.search, size: 26),
          ),
        ],
      ),
    );
  }

  /// Bloc gris « Votre prochaine coiffure commence ici ».
  Widget _banniereReservation() {
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 16),
      decoration: BoxDecoration(
        color: CouleursApp.grisBloc,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Votre prochaine coiffure\ncommence ici',
              style: StylesTexte.normal.copyWith(fontSize: 20)),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: () => widget.ouvrirServices(null, ''),
            style: ElevatedButton.styleFrom(
              backgroundColor: CouleursApp.or,
              foregroundColor: CouleursApp.noir,
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
                side: const BorderSide(color: CouleursApp.brun),
              ),
            ),
            child: const Text('RÉSERVEZ UN RENDEZ-VOUS →',
                style: StylesTexte.bouton),
          ),
        ],
      ),
    );
  }

  /// Ajout : rappel du prochain rendez-vous (s'il y en a un).
  Widget _prochainRendezVous() {
    final cliente = ServiceCompte.utilisatriceConnectee;
    if (cliente == null) return const SizedBox.shrink();
    final aVenir = ServiceRendezVous.aVenir(cliente.email);
    if (aVenir.isEmpty) return const SizedBox.shrink();

    final prochain = aVenir.first;
    final prestation = Catalogue.prestationParId(prochain.idPrestation);
    final d = prochain.dateHeure;

    return Padding(
      padding: const EdgeInsets.only(top: 14),
      child: GestureDetector(
        onTap: widget.ouvrirRendezVous,
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: CouleursApp.or, width: 1.5),
          ),
          child: Row(
            children: [
              const Icon(Icons.event_available, color: CouleursApp.brun),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Prochain RDV : ${prestation?.nom ?? ''}\n'
                  '${FormatDate.jour(d)} ${FormatDate.dateComplete(d)} '
                  'à ${FormatDate.heure(d)}',
                  style: StylesTexte.petit.copyWith(
                      color: CouleursApp.brun, fontWeight: FontWeight.w600),
                ),
              ),
              const Icon(Icons.chevron_right, color: CouleursApp.brun),
            ],
          ),
        ),
      ),
    );
  }

  /// Image encadrée + nom de la catégorie (Tresses / Perruques / Soins).
  Widget _carteCategorie(Categorie categorie) {
    return GestureDetector(
      onTap: () => widget.ouvrirServices(categorie, ''),
      child: Column(
        children: [
          AspectRatio(
            aspectRatio: 120 / 173,
            child: Image.asset(categorie.image, fit: BoxFit.cover),
          ),
          const SizedBox(height: 6),
          Text(categorie.nom, style: StylesTexte.normal.copyWith(fontSize: 16)),
        ],
      ),
    );
  }
}