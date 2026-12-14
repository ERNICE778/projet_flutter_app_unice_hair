import 'package:flutter/material.dart';

import '../constantes/infos_salon.dart';
import '../modeles/rendez_vous.dart';
import '../services/catalogue.dart';
import '../services/service_rendez_vous.dart';
import '../theme/couleurs.dart';
import '../theme/styles_texte.dart';
import '../utilitaires/format_date.dart';
import '../widgets/bandeau_info.dart';
import '../widgets/bouton_dore.dart';
import '../widgets/carte_rendez_vous.dart';
import '../widgets/choix_reservation.dart';
import '../widgets/entete_page.dart';

/// Nouvelle page (absente de la maquette) : MODIFIER LE RENDEZ-VOUS.
/// Même style que « DATE & HEURE ». La règle des 3 jours s'applique.
/// Renvoie true à la page précédente (Navigator.pop) si le rendez-vous change.
class PageModifierRendezVous extends StatefulWidget {
  const PageModifierRendezVous({super.key, required this.idRendezVous});

  final String idRendezVous;

  @override
  State<PageModifierRendezVous> createState() =>
      _PageModifierRendezVousState();
}

class _PageModifierRendezVousState extends State<PageModifierRendezVous> {
  RendezVous? _original;
  DateTime? _jour;
  String? _creneau;
  String? _idCoiffeuse;
  final _remarque = TextEditingController();
  bool _enregistrement = false;

  @override
  void initState() {
    super.initState();
    final rdv = ServiceRendezVous.parId(widget.idRendezVous);
    if (rdv != null) {
      _original = rdv;
      _jour = FormatDate.dateSeule(rdv.dateHeure);
      _creneau = FormatDate.creneauDe(rdv.dateHeure);
      _idCoiffeuse = rdv.idCoiffeuse;
      _remarque.text = rdv.remarque;
    }
  }

  @override
  void dispose() {
    _remarque.dispose();
    super.dispose();
  }

  /// Le bouton n'est actif que si quelque chose a changé.
  bool _aDesChangements() {
    final rdv = _original!;
    if (_jour == null || _creneau == null) return false;
    return FormatDate.combiner(_jour!, _creneau!) != rdv.dateHeure ||
        _idCoiffeuse != rdv.idCoiffeuse ||
        _remarque.text.trim() != rdv.remarque;
  }

  Future<void> _enregistrer() async {
    final rdv = _original!;
    String? erreur;
    if (_jour == null) {
      erreur = 'Veuillez choisir une date.';
    } else if (_creneau == null) {
      erreur = 'Veuillez choisir un créneau horaire.';
    } else if (!ChoixReservation.creneauDisponible(_jour!, _creneau!,
        idCoiffeuse: _idCoiffeuse, idIgnore: rdv.id)) {
      erreur = 'Cette coiffeuse n’est pas disponible à ce créneau.';
    }
    DateTime? nouvelleDate;
    if (erreur == null) {
      nouvelleDate = FormatDate.combiner(_jour!, _creneau!);
      // La nouvelle date doit elle aussi respecter le délai de 3 jours.
      final delai = nouvelleDate.difference(DateTime.now());
      if (delai < const Duration(days: InfosSalon.delaiModificationJours)) {
        erreur = 'La nouvelle date doit être au moins 3 jours après aujourd’hui.';
      }
    }
    if (erreur != null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(erreur)));
      return;
    }

    setState(() => _enregistrement = true);
    final resultat = await ServiceRendezVous.modifier(rdv.copier(
      dateHeure: nouvelleDate,
      idCoiffeuse: _idCoiffeuse,
      remarque: _remarque.text.trim(),
    ));
    if (!mounted) return;
    setState(() => _enregistrement = false);
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(resultat ??
            'Rendez-vous déplacé au ${FormatDate.dateComplete(nouvelleDate!)} '
                'à ${FormatDate.heure(nouvelleDate)}.')));
    // On renvoie true à la page précédente pour qu'elle se mette à jour.
    if (resultat == null) Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final rdv = _original;
    if (rdv == null) {
      return const Scaffold(
        body: SafeArea(
          child: Column(children: [
            EntetePage(titre: 'MODIFIER LE\nRENDEZ-VOUS'),
            Expanded(child: Center(child: Text('Rendez-vous introuvable.'))),
          ]),
        ),
      );
    }
    final bloque = !rdv.peutEtreModifie();
    final prestation = Catalogue.prestationParId(rdv.idPrestation);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const EntetePage(titre: 'MODIFIER LE\nRENDEZ-VOUS'),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(22, 0, 22, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text('RENDEZ-VOUS ACTUEL',
                        style: StylesTexte.petit.copyWith(
                            color: CouleursApp.brun,
                            fontWeight: FontWeight.w700)),
                    const SizedBox(height: 8),
                    CarteRendezVous(rendezVous: rdv),
                    const SizedBox(height: 16),
                    if (bloque)
                      const BandeauInfo(
                        icone: Icons.lock_outline,
                        texte: 'Ce rendez-vous a lieu dans moins de trois jours : '
                            'il ne peut plus être modifié depuis l’application.',
                      )
                    else ...[
                      BandeauInfo(
                        texte: 'Modifiable jusqu’au '
                            '${FormatDate.dateComplete(rdv.dateLimite)}. '
                            'La nouvelle date doit être à plus de 3 jours.',
                      ),
                      const SizedBox(height: 20),
                      Text('NOUVELLE DATE POUR : ${prestation?.nom ?? ''}',
                          textAlign: TextAlign.center,
                          style:
                              StylesTexte.titreSection.copyWith(fontSize: 15)),
                      const SizedBox(height: 12),
                      ChoixReservation(
                        jour: _jour,
                        creneau: _creneau,
                        idCoiffeuse: _idCoiffeuse,
                        idRendezVousIgnore: rdv.id,
                        joursMinimum: InfosSalon.delaiModificationJours,
                        onJour: (jour) => setState(() {
                          _jour = jour;
                          _creneau = null;
                        }),
                        onCreneau: (creneau) =>
                            setState(() => _creneau = creneau),
                        onCoiffeuse: (id) => setState(() => _idCoiffeuse = id),
                      ),
                      const SizedBox(height: 20),
                      TextField(
                        controller: _remarque,
                        maxLines: 2,
                        maxLength: 150,
                        onChanged: (texte) => setState(() {}),
                        decoration: InputDecoration(
                          labelText: 'Note pour la coiffeuse (facultatif)',
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10)),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: const BorderSide(
                                color: CouleursApp.brun, width: 1.5),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            if (!bloque)
              Padding(
                padding: const EdgeInsets.fromLTRB(30, 6, 30, 16),
                child: BoutonDore(
                  texte: 'ENREGISTRER LES MODIFICATIONS',
                  largeur: double.infinity,
                  chargement: _enregistrement,
                  onPressed: _aDesChangements() ? _enregistrer : null,
                ),
              ),
          ],
        ),
      ),
    );
  }
}