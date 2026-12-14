import 'package:flutter/material.dart';

import '../modeles/prestation.dart';
import '../modeles/reservation.dart';
import '../services/catalogue.dart';
import '../utilitaires/format_date.dart';
import '../widgets/bouton_dore.dart';
import '../widgets/choix_reservation.dart';
import '../widgets/entete_page.dart';
import 'page_recapitulatif.dart';

/// Page « DATE & HEURE » (« iPhone 18 Pro Max - 4 »).
class PageDateHeure extends StatefulWidget {
  const PageDateHeure({super.key, required this.prestation});

  final Prestation prestation;

  @override
  State<PageDateHeure> createState() => _PageDateHeureState();
}

class _PageDateHeureState extends State<PageDateHeure> {
  DateTime? _jour;
  String? _creneau;
  String? _idCoiffeuse;

  /// Retourne un message si un choix manque, sinon null.
  String? _verifierChoix() {
    if (_jour == null) return 'Veuillez choisir une date.';
    if (_creneau == null) return 'Veuillez choisir un créneau horaire.';
    if (_idCoiffeuse == null) return 'Veuillez choisir une coiffeuse.';
    if (!ChoixReservation.creneauDisponible(_jour!, _creneau!,
        idCoiffeuse: _idCoiffeuse)) {
      return 'Cette coiffeuse n’est pas disponible à ce créneau.';
    }
    return null;
  }

  void _suivant() {
    final erreur = _verifierChoix();
    if (erreur != null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(erreur)));
      return;
    }
    final reservation = Reservation(
      prestation: widget.prestation,
      coiffeuse: Catalogue.coiffeuseParId(_idCoiffeuse!)!,
      dateHeure: FormatDate.combiner(_jour!, _creneau!),
    );
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PageRecapitulatif(reservation: reservation),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const EntetePage(titre: 'DATE & HEURE'),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(22, 0, 22, 16),
                child: ChoixReservation(
                  jour: _jour,
                  creneau: _creneau,
                  idCoiffeuse: _idCoiffeuse,
                  onJour: (jour) => setState(() {
                    _jour = jour;
                    _creneau = null; // les créneaux libres changent avec le jour
                  }),
                  onCreneau: (creneau) => setState(() => _creneau = creneau),
                  onCoiffeuse: (id) => setState(() => _idCoiffeuse = id),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(50, 6, 50, 16),
              child: BoutonDore(
                texte: 'SUIVANT',
                largeur: double.infinity,
                onPressed: _suivant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}