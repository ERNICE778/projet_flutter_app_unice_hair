import 'package:flutter/material.dart';

import '../theme/couleurs.dart';
import '../theme/styles_texte.dart';
import '../utilitaires/format_date.dart';

/// Calendrier encadré de la maquette (« <  DÉCEMBRE 2026  > »).
///
/// Les jours passés et les jours refusés par [jourAutorise]
/// (ex. dimanche, salon fermé) sont grisés et barrés.
class CalendrierMois extends StatefulWidget {
  const CalendrierMois({
    super.key,
    required this.jourChoisi,
    required this.onJourChoisi,
    required this.jourAutorise,
  });

  final DateTime? jourChoisi;
  final ValueChanged<DateTime> onJourChoisi;
  final bool Function(DateTime jour) jourAutorise;

  @override
  State<CalendrierMois> createState() => _CalendrierMoisState();
}

class _CalendrierMoisState extends State<CalendrierMois> {
  /// Mois affiché (le 1er du mois).
  late DateTime _mois;

  static const List<String> _lettresJours = ['L', 'M', 'M', 'J', 'V', 'S', 'D'];

  @override
  void initState() {
    super.initState();
    final reference = widget.jourChoisi ?? DateTime.now();
    _mois = DateTime(reference.year, reference.month);
  }

  bool get _peutReculer {
    final maintenant = DateTime.now();
    return _mois.isAfter(DateTime(maintenant.year, maintenant.month));
  }

  void _changerMois(int decalage) {
    setState(() {
      _mois = DateTime(_mois.year, _mois.month + decalage);
    });
  }

  @override
  Widget build(BuildContext context) {
    // Nombre de jours du mois : le jour 0 du mois suivant = dernier jour.
    final nbJours = DateTime(_mois.year, _mois.month + 1, 0).day;
    // Cases vides avant le 1er (lundi = 1 ... dimanche = 7).
    final casesVides = DateTime(_mois.year, _mois.month, 1).weekday - 1;
    final nbLignes = ((casesVides + nbJours) / 7).ceil();

    return Container(
      padding: const EdgeInsets.fromLTRB(10, 6, 10, 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: CouleursApp.brun, width: 2.5),
      ),
      child: Column(
        children: [
          Row(
            children: [
              IconButton(
                onPressed: _peutReculer ? () => _changerMois(-1) : null,
                icon: const Icon(Icons.chevron_left, size: 28),
              ),
              Expanded(
                child: Text(
                  FormatDate.moisAnnee(_mois),
                  textAlign: TextAlign.center,
                  style: StylesTexte.gras.copyWith(fontSize: 17),
                ),
              ),
              IconButton(
                onPressed: () => _changerMois(1),
                icon: const Icon(Icons.chevron_right, size: 28),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              for (final lettre in _lettresJours)
                Expanded(
                  child: Text(lettre,
                      textAlign: TextAlign.center,
                      style: StylesTexte.gras.copyWith(fontSize: 16)),
                ),
            ],
          ),
          const SizedBox(height: 4),
          for (var ligne = 0; ligne < nbLignes; ligne++)
            Row(
              children: [
                for (var colonne = 0; colonne < 7; colonne++)
                  Expanded(
                    child: _caseJour(ligne * 7 + colonne - casesVides + 1, nbJours),
                  ),
              ],
            ),
        ],
      ),
    );
  }

  Widget _caseJour(int numero, int nbJours) {
    if (numero < 1 || numero > nbJours) return const SizedBox(height: 38);

    final jour = DateTime(_mois.year, _mois.month, numero);
    final aujourdhui = FormatDate.dateSeule(DateTime.now());
    final autorise = !jour.isBefore(aujourdhui) && widget.jourAutorise(jour);
    final choisi = widget.jourChoisi != null &&
        FormatDate.memeJour(jour, widget.jourChoisi!);
    final estAujourdhui = FormatDate.memeJour(jour, aujourdhui);

    Border? bordure;
    if (choisi) {
      bordure = Border.all(color: CouleursApp.brun, width: 1.5);
    } else if (estAujourdhui) {
      bordure = Border.all(color: CouleursApp.or, width: 1.5);
    }

    return GestureDetector(
      onTap: autorise ? () => widget.onJourChoisi(jour) : null,
      child: Container(
        height: 34,
        margin: const EdgeInsets.all(2),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: choisi ? CouleursApp.or : null,
          border: bordure,
        ),
        child: Text(
          '$numero',
          style: StylesTexte.gras.copyWith(
            fontSize: 16,
            color: autorise ? CouleursApp.noir : Colors.black26,
            decoration: autorise ? null : TextDecoration.lineThrough,
          ),
        ),
      ),
    );
  }
}