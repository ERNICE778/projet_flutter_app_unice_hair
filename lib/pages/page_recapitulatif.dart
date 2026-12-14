import 'package:flutter/material.dart';

import '../constantes/infos_salon.dart';
import '../constantes/routes_app.dart';
import '../modeles/reservation.dart';
import '../services/service_compte.dart';
import '../services/service_rendez_vous.dart';
import '../theme/couleurs.dart';
import '../theme/styles_texte.dart';
import '../utilitaires/format_date.dart';
import '../widgets/bouton_dore.dart';
import '../widgets/entete_page.dart';
import '../widgets/image_arrondie.dart';

/// Page « RÉCAPITULATIF DE LA RÉSERVATION » (« iPhone 18 Pro Max - 5 »).
class PageRecapitulatif extends StatefulWidget {
  const PageRecapitulatif({super.key, required this.reservation});

  final Reservation reservation;

  @override
  State<PageRecapitulatif> createState() => _PageRecapitulatifState();
}

class _PageRecapitulatifState extends State<PageRecapitulatif> {
  final _remarque = TextEditingController();
  bool _enregistrement = false;

  @override
  void dispose() {
    _remarque.dispose();
    super.dispose();
  }

  Future<void> _confirmer() async {
    final r = widget.reservation;

    // Dernière vérification : le créneau a pu être pris entre-temps
    if (ServiceRendezVous.creneauPris(r.coiffeuse.id, r.dateHeure)) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text('Ce créneau vient d’être réservé, choisissez-en un autre.')));
      return;
    }

    setState(() => _enregistrement = true);
    await ServiceRendezVous.ajouter(
      emailCliente: ServiceCompte.utilisatriceConnectee!.email,
      idPrestation: r.prestation.id,
      idCoiffeuse: r.coiffeuse.id,
      dateHeure: r.dateHeure,
      prix: r.prestation.prix,
      remarque: _remarque.text.trim(),
    );
    if (!mounted) return;
    setState(() => _enregistrement = false);

    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        icon: const Icon(Icons.check_circle, color: CouleursApp.or, size: 52),
        title: const Text('Rendez-vous confirmé !', textAlign: TextAlign.center),
        content: Text(
          '${r.prestation.nom} avec ${r.coiffeuse.nom}\n'
          'le ${FormatDate.dateComplete(r.dateHeure)} à '
          '${FormatDate.heure(r.dateHeure)}.',
          textAlign: TextAlign.center,
        ),
        actionsAlignment: MainAxisAlignment.center,
        actions: [
          BoutonDore(
            texte: 'Voir mes rendez-vous',
            largeur: 220,
            hauteur: 44,
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
    );
    if (!mounted) return;
    // Retour à la page principale sur l'onglet RDV (numéro 2) :
    // on vide la pile et on passe l'onglet en argument de la route.
    Navigator.pushNamedAndRemoveUntil(
      context,
      RoutesApp.principale,
      (route) => false,
      arguments: 2,
    );
  }

  @override
  Widget build(BuildContext context) {
    final r = widget.reservation;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const EntetePage(titre: 'RÉCAPITULATIF DE\nLA\nRÉSERVATION'),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
                child: Container(
                  padding: const EdgeInsets.fromLTRB(16, 18, 16, 22),
                  decoration: BoxDecoration(
                    border: Border.all(color: CouleursApp.brun, width: 4),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ImageArrondie(
                            chemin: r.prestation.image,
                            largeur: 100,
                            hauteur: 100,
                            alignement: Alignment.topCenter,
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text('PRESTATION', style: StylesTexte.gras),
                                const SizedBox(height: 4),
                                Text(r.prestation.nom, style: StylesTexte.gras),
                                const SizedBox(height: 8),
                                Text(
                                    'Durée ${FormatDate.duree(r.prestation.dureeHeures)}',
                                    style: StylesTexte.normal),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 28),
                      _ligne('Date', FormatDate.dateComplete(r.dateHeure)),
                      _ligne('Heure', FormatDate.heureRecap(r.dateHeure)),
                      _ligne('Coiffeuse', r.coiffeuse.nom),
                      _ligne('Adresse du salon', InfosSalon.adresse),
                      const SizedBox(height: 10),
                      // Ajout : remarque facultative pour la coiffeuse
                      TextField(
                        controller: _remarque,
                        maxLines: 2,
                        maxLength: 150,
                        decoration: InputDecoration(
                          labelText: 'Note pour la coiffeuse (facultatif)',
                          labelStyle: StylesTexte.petit,
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10)),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: const BorderSide(
                                color: CouleursApp.brun, width: 1.5),
                          ),
                        ),
                      ),
                      const SizedBox(height: 4),
                      // Ligne pointillée brune comme dans la maquette
                      Text(
                        '-' * 60,
                        maxLines: 1,
                        overflow: TextOverflow.clip,
                        softWrap: false,
                        style: StylesTexte.gras
                            .copyWith(color: CouleursApp.brun, letterSpacing: 2),
                      ),
                      const SizedBox(height: 18),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('Total à payer :',
                              style: StylesTexte.gras.copyWith(fontSize: 20)),
                          const SizedBox(width: 24),
                          Text('${r.prestation.prix}\$',
                              style: StylesTexte.gras.copyWith(fontSize: 20)),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text('Paiement sur place au salon',
                          textAlign: TextAlign.center,
                          style: StylesTexte.petit
                              .copyWith(color: CouleursApp.brunRose)),
                      const SizedBox(height: 26),
                      Center(
                        child: BoutonDore(
                          texte: 'CONFIRMER',
                          largeur: 190,
                          hauteur: 46,
                          chargement: _enregistrement,
                          onPressed: _confirmer,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Une ligne « libellé ............ valeur » en gras.
  Widget _ligne(String libelle, String valeur) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        children: [
          Text(libelle, style: StylesTexte.gras),
          const SizedBox(width: 12),
          Expanded(
            child: Text(valeur,
                textAlign: TextAlign.right, style: StylesTexte.gras),
          ),
        ],
      ),
    );
  }
}