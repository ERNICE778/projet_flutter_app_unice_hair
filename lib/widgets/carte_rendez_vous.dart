import 'package:flutter/material.dart';

import '../modeles/rendez_vous.dart';
import '../services/catalogue.dart';
import '../theme/couleurs.dart';
import '../theme/styles_texte.dart';
import '../utilitaires/format_date.dart';

/// Carte d'un rendez-vous : pastille « 22 OCT », prestation,
/// « Jeudi 14:00 », puis les boutons donnés dans [boutons].
class CarteRendezVous extends StatelessWidget {
  const CarteRendezVous({
    super.key,
    required this.rendezVous,
    this.boutons = const [],
    this.basDeCarte,
    this.passe = false,
  });

  final RendezVous rendezVous;
  final List<Widget> boutons;
  final Widget? basDeCarte;

  /// Rendez-vous passé : pastille brun rosé.
  final bool passe;

  @override
  Widget build(BuildContext context) {
    final prestation = Catalogue.prestationParId(rendezVous.idPrestation);
    final coiffeuse = Catalogue.coiffeuseParId(rendezVous.idCoiffeuse);
    final d = rendezVous.dateHeure;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: CouleursApp.blanc,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: CouleursApp.noir, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Pastille de date
              Container(
                width: 74,
                height: 62,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: passe ? CouleursApp.brunRose : CouleursApp.brun,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Text(
                  '${d.day}\n${FormatDate.moisCourt(d)}',
                  textAlign: TextAlign.center,
                  style: StylesTexte.gras.copyWith(
                    color: CouleursApp.blanc,
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                    height: 1.2,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(prestation?.nom ?? 'Prestation',
                        style: StylesTexte.gras.copyWith(fontSize: 17)),
                    const SizedBox(height: 4),
                    Text('${FormatDate.jour(d)} ${FormatDate.heure(d)}',
                        style: StylesTexte.gras.copyWith(fontSize: 16)),
                    const SizedBox(height: 4),
                    Text(
                      'Avec ${coiffeuse?.nom ?? '-'} · ${rendezVous.prix}\$',
                      style: StylesTexte.petit
                          .copyWith(color: CouleursApp.brunRose),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (rendezVous.remarque.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text('Note : ${rendezVous.remarque}',
                style: StylesTexte.petit.copyWith(fontStyle: FontStyle.italic)),
          ],
          if (boutons.isNotEmpty) ...[
            const SizedBox(height: 16),
            Row(
              children: [
                for (var i = 0; i < boutons.length; i++) ...[
                  Expanded(child: boutons[i]),
                  if (i < boutons.length - 1) const SizedBox(width: 12),
                ],
              ],
            ),
          ],
          if (basDeCarte != null) ...[
            const SizedBox(height: 10),
            basDeCarte!,
          ],
        ],
      ),
    );
  }
}