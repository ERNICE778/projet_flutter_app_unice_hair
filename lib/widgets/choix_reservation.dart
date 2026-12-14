import 'package:flutter/material.dart';

import '../constantes/infos_salon.dart';
import '../services/catalogue.dart';
import '../services/service_rendez_vous.dart';
import '../theme/styles_texte.dart';
import '../utilitaires/format_date.dart';
import 'calendrier_mois.dart';
import 'carte_coiffeuse.dart';
import 'creneau_horaire.dart';

// Bloc commun aux pages « DATE & HEURE » et « MODIFIER LE RENDEZ-VOUS » :
// calendrier, créneaux disponibles et choix de la coiffeuse.
class ChoixReservation extends StatelessWidget {
  const ChoixReservation({
    super.key,
    required this.jour,
    required this.creneau,
    required this.idCoiffeuse,
    required this.onJour,
    required this.onCreneau,
    required this.onCoiffeuse,
    this.idRendezVousIgnore,
    this.joursMinimum = 0,
  });

  final DateTime? jour;
  final String? creneau;
  final String? idCoiffeuse;
  final ValueChanged<DateTime> onJour;
  final ValueChanged<String> onCreneau;
  final ValueChanged<String> onCoiffeuse;

  // Rendez-vous en cours de modification (son créneau reste libre).
  final String? idRendezVousIgnore;

  // Nombre de jours minimum à partir d'aujourd'hui
  // (3 pour une modification : règle des 3 jours).
  final int joursMinimum;

  //Salon fermé le dimanche, réservation au plus 3 mois à l'avance.
  static bool jourOuvert(DateTime jour) {
    return jour.weekday != DateTime.sunday &&
        jour.isBefore(DateTime.now().add(const Duration(days: 90)));
  }

  // Un créneau est disponible s'il n'est pas passé et si la coiffeuse
  // choisie (ou au moins une coiffeuse) est libre.
  static bool creneauDisponible(DateTime jour, String creneau,
      {String? idCoiffeuse, String? idIgnore}) {
    final dateHeure = FormatDate.combiner(jour, creneau);
    if (dateHeure.isBefore(DateTime.now())) return false;

    final ids = <String>[];
    if (idCoiffeuse != null) {
      ids.add(idCoiffeuse);
    } else {
      for (final c in Catalogue.coiffeuses) {
        ids.add(c.id);
      }
    }
    return ids.any((id) =>
        !ServiceRendezVous.creneauPris(id, dateHeure, idIgnore: idIgnore));
  }

  bool _jourAutorise(DateTime j) {
    final premierJour = FormatDate.dateSeule(DateTime.now())
        .add(Duration(days: joursMinimum));
    return jourOuvert(j) && !j.isBefore(premierJour);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CalendrierMois(
          jourChoisi: jour,
          onJourChoisi: onJour,
          jourAutorise: _jourAutorise,
        ),
        const SizedBox(height: 26),
        const Text('CRÉNEAUX HORAIRES DISPONIBLES',
            textAlign: TextAlign.center, style: StylesTexte.titreSection),
        const SizedBox(height: 14),
        if (jour == null)
          Text('Choisissez d’abord une date dans le calendrier.',
              textAlign: TextAlign.center,
              style: StylesTexte.petit.copyWith(color: Colors.black54))
        else
          Wrap(
            alignment: WrapAlignment.spaceEvenly,
            spacing: 12,
            runSpacing: 10,
            children: [
              for (final c in InfosSalon.creneaux)
                CreneauHoraire(
                  texte: c,
                  choisi: c == creneau,
                  disponible: creneauDisponible(jour!, c,
                      idCoiffeuse: idCoiffeuse, idIgnore: idRendezVousIgnore),
                  onTap: () => onCreneau(c),
                ),
            ],
          ),
        const SizedBox(height: 28),
        const Text('NOS COIFFEUSES',
            textAlign: TextAlign.center, style: StylesTexte.titreSection),
        const SizedBox(height: 14),
        Wrap(
          alignment: WrapAlignment.spaceEvenly,
          spacing: 16,
          runSpacing: 16,
          children: [
            for (final c in Catalogue.coiffeuses)
              CarteCoiffeuse(
                coiffeuse: c,
                choisie: c.id == idCoiffeuse,
                onTap: () => onCoiffeuse(c.id),
              ),
          ],
        ),
      ],
    );
  }
}