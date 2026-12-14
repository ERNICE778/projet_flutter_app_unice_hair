import 'package:flutter/material.dart';

import '../modeles/rendez_vous.dart';
import '../services/catalogue.dart';
import '../services/service_compte.dart';
import '../services/service_rendez_vous.dart';
import '../theme/couleurs.dart';
import '../theme/styles_texte.dart';
import '../utilitaires/format_date.dart';
import '../widgets/bandeau_info.dart';
import '../widgets/bouton_dore.dart';
import '../widgets/bouton_pilule.dart';
import '../widgets/carte_rendez_vous.dart';
import 'page_detail_prestation.dart';
import 'page_modifier_rendez_vous.dart';

/// Page « MES RENDEZ-VOUS » (« iPhone 18 Pro Max - 6 ») : À venir / Passés.
class PageMesRendezVous extends StatefulWidget {
  const PageMesRendezVous({super.key, required this.onReserver});

  /// Ouvre l'onglet Services quand il n'y a aucun rendez-vous.
  final VoidCallback onReserver;

  @override
  State<PageMesRendezVous> createState() => _PageMesRendezVousState();
}

class _PageMesRendezVousState extends State<PageMesRendezVous> {
  bool _afficherAVenir = true;

  @override
  Widget build(BuildContext context) {
    // Les listes sont relues à chaque build : après un setState(),
    // la page affiche toujours les données à jour.
    final email = ServiceCompte.utilisatriceConnectee?.email ?? '';
    final aVenir = ServiceRendezVous.aVenir(email);
    final passes = ServiceRendezVous.passes(email);

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
        children: [
          const Text('MES RENDEZ-VOUS',
              textAlign: TextAlign.center, style: StylesTexte.titrePage),
          const SizedBox(height: 22),
          _ongletsAVenirPasses(),
          const SizedBox(height: 22),
          if (_afficherAVenir)
            ..._listeAVenir(aVenir)
          else
            ..._listePasses(passes),
        ],
      ),
    );
  }

  // ---------- Bascule « À venir / Passés » ----------

  Widget _ongletsAVenirPasses() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: CouleursApp.or,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        children: [
          _segment('À venir', true),
          _segment('Passés', false),
        ],
      ),
    );
  }

  Widget _segment(String texte, bool valeur) {
    final actif = _afficherAVenir == valeur;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _afficherAVenir = valeur),
        child: Container(
          height: 40,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: actif ? CouleursApp.blanc : Colors.transparent,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(texte, style: StylesTexte.gras.copyWith(fontSize: 17)),
        ),
      ),
    );
  }

  // ---------- Onglet « À venir » ----------

  List<Widget> _listeAVenir(List<RendezVous> liste) {
    if (liste.isEmpty) {
      return [
        _messageVide(
            'Aucun rendez-vous à venir.\nRéservez votre prochaine coiffure !'),
        const SizedBox(height: 16),
        Center(
          child: BoutonDore(
              texte: 'RÉSERVER', largeur: 200, onPressed: widget.onReserver),
        ),
      ];
    }
    final titreSection = StylesTexte.titreSection
        .copyWith(color: CouleursApp.brun, fontWeight: FontWeight.w600);
    return [
      Text('PROCHAIN RENDEZ-VOUS', style: titreSection),
      const SizedBox(height: 12),
      for (var i = 0; i < liste.length; i++) ...[
        if (i == 1) ...[
          const SizedBox(height: 6),
          Text('À VENIR ENSUITE',
              style: StylesTexte.petit.copyWith(
                  color: CouleursApp.brun, fontWeight: FontWeight.w600)),
          const SizedBox(height: 10),
        ],
        _carteAVenir(liste[i]),
        const SizedBox(height: 14),
      ],
      const SizedBox(height: 8),
      const BandeauInfo(
        texte: 'Vous avez jusqu’à trois jours avant votre rendez-vous '
            'pour le modifier ou l’annuler.',
      ),
    ];
  }

  Widget _carteAVenir(RendezVous rdv) {
    final modifiable = rdv.peutEtreModifie();
    return CarteRendezVous(
      rendezVous: rdv,
      boutons: [
        BoutonPilule(
          texte: 'Modifier',
          onPressed: modifiable ? () => _modifier(rdv) : null,
        ),
        BoutonPilule(
          texte: 'Annuler',
          style: StylePilule.contourDore,
          onPressed: modifiable ? () => _annuler(rdv) : null,
        ),
      ],
      basDeCarte: modifiable
          ? Text(
              'Modifiable jusqu’au ${FormatDate.dateComplete(rdv.dateLimite)} '
              'à ${FormatDate.heure(rdv.dateLimite)}',
              textAlign: TextAlign.center,
              style: StylesTexte.petit
                  .copyWith(fontSize: 12, color: CouleursApp.brunRose),
            )
          : Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.lock_outline,
                    size: 16, color: CouleursApp.erreur),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    'Moins de 3 jours : modification impossible. '
                    'Appelez le salon.',
                    style: StylesTexte.petit
                        .copyWith(fontSize: 12, color: CouleursApp.erreur),
                  ),
                ),
              ],
            ),
    );
  }

  /// Ouvre la page de modification et attend son résultat (Navigator.pop).
  Future<void> _modifier(RendezVous rdv) async {
    final modifie = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (context) => PageModifierRendezVous(idRendezVous: rdv.id),
      ),
    );
    if (modifie == true) setState(() {});
  }

  Future<void> _annuler(RendezVous rdv) async {
    final confirme = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Annuler le rendez-vous ?'),
        content: Text(
            'Votre rendez-vous du ${FormatDate.dateComplete(rdv.dateHeure)} '
            'à ${FormatDate.heure(rdv.dateHeure)} sera supprimé.'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Garder')),
          TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Annuler le RDV',
                  style: TextStyle(color: CouleursApp.erreur))),
        ],
      ),
    );
    if (confirme != true) return;
    final erreur = await ServiceRendezVous.annuler(rdv.id);
    if (!mounted) return;
    setState(() {}); // la carte disparaît de la liste
    ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(erreur ?? 'Rendez-vous annulé.')));
  }

  // ---------- Onglet « Passés » ----------

  List<Widget> _listePasses(List<RendezVous> liste) {
    if (liste.isEmpty) {
      return [_messageVide('Aucun rendez-vous passé.')];
    }
    return [
      Text('HISTORIQUE',
          style: StylesTexte.titreSection
              .copyWith(color: CouleursApp.brun, fontWeight: FontWeight.w600)),
      const SizedBox(height: 12),
      for (final rdv in liste) ...[
        CarteRendezVous(
          rendezVous: rdv,
          passe: true,
          boutons: [
            BoutonPilule(
              texte: 'Réserver à nouveau',
              taillePolice: 13,
              onPressed: () => _reserverANouveau(rdv),
            ),
            BoutonPilule(
              texte: 'Supprimer',
              style: StylePilule.contourDore,
              taillePolice: 13,
              onPressed: () => _supprimerDeHistorique(rdv),
            ),
          ],
        ),
        const SizedBox(height: 14),
      ],
    ];
  }

  void _reserverANouveau(RendezVous rdv) {
    final prestation = Catalogue.prestationParId(rdv.idPrestation);
    if (prestation == null) return;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PageDetailPrestation(prestation: prestation),
      ),
    );
  }

  Future<void> _supprimerDeHistorique(RendezVous rdv) async {
    final confirme = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Supprimer de l’historique ?'),
        content: const Text('Ce rendez-vous passé sera retiré de la liste.'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Non')),
          TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Supprimer')),
        ],
      ),
    );
    if (confirme != true) return;
    await ServiceRendezVous.retirerDeHistorique(rdv.id);
    setState(() {}); // reconstruit la liste sans ce rendez-vous
  }

  Widget _messageVide(String texte) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 36),
      child: Column(
        children: [
          const Icon(Icons.event_busy, size: 56, color: CouleursApp.or),
          const SizedBox(height: 12),
          Text(texte, textAlign: TextAlign.center, style: StylesTexte.normal),
        ],
      ),
    );
  }
}