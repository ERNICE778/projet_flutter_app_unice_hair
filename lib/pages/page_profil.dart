import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../constantes/infos_salon.dart';
import '../constantes/routes_app.dart';
import '../services/service_compte.dart';
import '../services/service_rendez_vous.dart';
import '../theme/couleurs.dart';
import '../theme/styles_texte.dart';
import '../widgets/bouton_dore.dart';
import 'page_modifier_profil.dart';

/// Page « MON PROFIL » (« iPhone 18 Pro Max - 7 »).
class PageProfil extends StatefulWidget {
  const PageProfil({super.key});

  @override
  State<PageProfil> createState() => _PageProfilState();
}

class _PageProfilState extends State<PageProfil> {
  /// Ouvre le formulaire puis rafraîchit la page si le profil a changé.
  Future<void> _ouvrirModification() async {
    final modifie = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (context) => const PageModifierProfil()),
    );
    if (modifie == true) setState(() {});
  }

  // Retour à la connexion en vidant toute la pile de pages.
  void _allerConnexion() {
    Navigator.pushNamedAndRemoveUntil(
        context, RoutesApp.connexion, (route) => false);
  }

  void _copier(String libelle, String valeur) {
    Clipboard.setData(ClipboardData(text: valeur));
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('$libelle copié : $valeur')));
  }

  Future<void> _deconnexion() async {
    final confirme = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Se déconnecter ?'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Non')),
          TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Oui')),
        ],
      ),
    );
    if (confirme != true) return;
    await ServiceCompte.deconnexion();
    _allerConnexion();
  }

  Future<void> _supprimerCompte() async {
    final confirme = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Supprimer mon compte ?'),
        content: const Text(
            'Votre compte et tous vos rendez-vous seront supprimés '
            'définitivement.'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Annuler')),
          TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Supprimer',
                  style: TextStyle(color: CouleursApp.erreur))),
        ],
      ),
    );
    if (confirme != true) return;
    final email = ServiceCompte.utilisatriceConnectee!.email;
    await ServiceRendezVous.supprimerTous(email);
    await ServiceCompte.supprimerCompte();
    _allerConnexion();
  }

  @override
  Widget build(BuildContext context) {
    final utilisatrice = ServiceCompte.utilisatriceConnectee;
    if (utilisatrice == null) return const SizedBox.shrink();

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(22, 24, 22, 24),
        children: [
          const Text('MON PROFIL',
              textAlign: TextAlign.center, style: StylesTexte.titrePage),
          const SizedBox(height: 20),
          _tuile(Icons.person, 'Nom', utilisatrice.nomComplet),
          _tuile(
            Icons.home_rounded,
            'Adresse du client',
            utilisatrice.adresse.isEmpty
                ? 'Non renseignée'
                : utilisatrice.adresse,
          ),
          _tuile(
            Icons.phone,
            'Téléphone',
            utilisatrice.telephone.isEmpty
                ? 'Non renseigné'
                : utilisatrice.telephone,
            aDroite: TextButton(
              onPressed: _ouvrirModification,
              child: Text('>modifier',
                  style: StylesTexte.gras.copyWith(fontSize: 14)),
            ),
          ),
          _tuile(Icons.mail_outline, 'Adresse e-mail', utilisatrice.email),
          const SizedBox(height: 4),
          _aProposDeNous(),
          const SizedBox(height: 22),
          BoutonDore(
            texte: 'Modifier mon profil',
            icone: Icons.edit_outlined,
            largeur: double.infinity,
            onPressed: _ouvrirModification,
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              foregroundColor: CouleursApp.brun,
              minimumSize: const Size.fromHeight(48),
              side: const BorderSide(color: CouleursApp.brun, width: 1.5),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
            ),
            onPressed: _deconnexion,
            icon: const Icon(Icons.logout),
            label: const Text('Se déconnecter',
                style: TextStyle(fontWeight: FontWeight.w700)),
          ),
          TextButton(
            onPressed: _supprimerCompte,
            child: const Text('Supprimer mon compte',
                style: TextStyle(color: CouleursApp.erreur)),
          ),
        ],
      ),
    );
  }

  // Encadré à contour brun avec une icône dorée (Nom, Adresse, Téléphone).
  // On utilise un ListTile vu en cours : leading / title / subtitle / trailing.
  Widget _tuile(IconData icone, String titre, String valeur, {Widget? aDroite}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: CouleursApp.brun, width: 2.5),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.only(left: 16, right: 8),
        leading: Icon(icone, color: CouleursApp.or, size: 30),
        title: Text(titre, style: StylesTexte.gras.copyWith(fontSize: 16)),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(valeur,
              style: StylesTexte.gras.copyWith(
                  fontWeight: FontWeight.w600, color: CouleursApp.texteFonce)),
        ),
        trailing: aDroite,
      ),
    );
  }

  // Section « À PROPOS DE NOUS » : réseaux, téléphone, adresse, support.
  Widget _aProposDeNous() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: CouleursApp.brun, width: 2.5),
      ),
      child: Column(
        children: [
          Text('À PROPOS DE NOUS',
              style: StylesTexte.titreSection.copyWith(fontSize: 19)),
          const SizedBox(height: 8),
          _ligneContact(Icons.camera_alt_outlined, const Color(0xFFE1306C),
              'Instagram', InfosSalon.instagram),
          _ligneContact(
              Icons.music_note, CouleursApp.noir, 'Tiktok', InfosSalon.tiktok),
          _ligneContact(Icons.phone, CouleursApp.or, 'Téléphone',
              InfosSalon.telephone),
          _ligneContact(Icons.location_on, CouleursApp.or, 'Adresse',
              InfosSalon.adresse),
          _ligneContact(Icons.schedule, CouleursApp.or, 'Horaires',
              InfosSalon.horaires),
          const Divider(color: CouleursApp.orClair),
          _ligneContact(Icons.chat_bubble_outline, CouleursApp.brun, 'Support',
              InfosSalon.emailSupport),
        ],
      ),
    );
  }

  // Une ligne de contact : un appui copie la valeur.
  Widget _ligneContact(
      IconData icone, Color couleur, String libelle, String valeur) {
    return ListTile(
      dense: true,
      contentPadding: EdgeInsets.zero,
      minLeadingWidth: 26,
      horizontalTitleGap: 12,
      leading: Icon(icone, color: couleur, size: 26),
      title: Text(libelle, style: StylesTexte.gras),
      trailing: Text(valeur, style: StylesTexte.gras),
      onTap: () => _copier(libelle, valeur),
    );
  }
}