import '../modeles/rendez_vous.dart';
import '../utilitaires/format_date.dart';
import 'stockage_local.dart';

/*Ajout, modification, suppression et affichage des rendez-vous.
Les rendez-vous sont dans une liste en mémoire, enregistrée en JSON
avec StockageLocal après chaque changement.*/

class ServiceRendezVous {
  static const String _cle = 'rendez_vous';
  static final List<RendezVous> _liste = [];

  static void charger() {
    _liste.clear();
    for (final json in StockageLocal.lireListe(_cle)) {
      _liste.add(RendezVous.depuisJson(json));
    }
  }

  static Future<void> _sauvegarder() async {
    final liste = _liste.map((r) => r.versJson()).toList();
    await StockageLocal.ecrireListe(_cle, liste);
  }

  /// Identifiant unique basé sur l'heure actuelle.
  static String _nouvelId() =>
      DateTime.now().microsecondsSinceEpoch.toString();

  /// Rendez-vous à venir d'une cliente, du plus proche au plus lointain.
  static List<RendezVous> aVenir(String email) {
    final liste =
        _liste.where((r) => r.emailCliente == email && !r.estPasse()).toList();
    liste.sort((a, b) => a.dateHeure.compareTo(b.dateHeure));
    return liste;
  }

  /// Rendez-vous passés d'une cliente, du plus récent au plus ancien.
  static List<RendezVous> passes(String email) {
    final liste =
        _liste.where((r) => r.emailCliente == email && r.estPasse()).toList();
    liste.sort((a, b) => b.dateHeure.compareTo(a.dateHeure));
    return liste;
  }

  static RendezVous? parId(String id) {
    for (final r in _liste) {
      if (r.id == id) return r;
    }
    return null;
  }

  // Vrai si la coiffeuse a déjà un rendez-vous à cette date et heure.
  // [idIgnore] : le rendez-vous en cours de modification.
  static bool creneauPris(String idCoiffeuse, DateTime dateHeure,
      {String? idIgnore}) {
    return _liste.any((r) =>
        r.id != idIgnore &&
        r.idCoiffeuse == idCoiffeuse &&
        r.dateHeure == dateHeure);
  }

  // AJOUT : bouton CONFIRMER du récapitulatif.
  static Future<void> ajouter({
    required String emailCliente,
    required String idPrestation,
    required String idCoiffeuse,
    required DateTime dateHeure,
    required int prix,
    String remarque = '',
  }) async {
    _liste.add(RendezVous(
      id: _nouvelId(),
      emailCliente: emailCliente,
      idPrestation: idPrestation,
      idCoiffeuse: idCoiffeuse,
      dateHeure: dateHeure,
      prix: prix,
      remarque: remarque,
    ));
    await _sauvegarder();
  }

  /// MODIFICATION : page « MODIFIER LE RENDEZ-VOUS ».
  /// Retourne un message d'erreur si la règle des 3 jours n'est pas respectée.
  static Future<String?> modifier(RendezVous nouveau) async {
    final index = _liste.indexWhere((r) => r.id == nouveau.id);
    if (index == -1) return 'Rendez-vous introuvable';
    if (!_liste[index].peutEtreModifie()) {
      return 'Ce rendez-vous ne peut plus être modifié (moins de 3 jours).';
    }
    _liste[index] = nouveau;
    await _sauvegarder();
    return null;
  }

  // SUPPRESSION : annulation d'un rendez-vous à venir.
  static Future<String?> annuler(String id) async {
    final rdv = parId(id);
    if (rdv == null) return 'Rendez-vous introuvable';
    if (!rdv.peutEtreModifie()) {
      return 'Ce rendez-vous ne peut plus être annulé (moins de 3 jours).';
    }
    _liste.removeWhere((r) => r.id == id);
    await _sauvegarder();
    return null;
  }

  // SUPPRESSION : retirer un rendez-vous passé de l'historique.
  static Future<void> retirerDeHistorique(String id) async {
    _liste.removeWhere((r) => r.id == id);
    await _sauvegarder();
  }

  // Supprime tous les rendez-vous d'une cliente (suppression du compte).
  static Future<void> supprimerTous(String email) async {
    _liste.removeWhere((r) => r.emailCliente == email);
    await _sauvegarder();
  }

  // Ajoute quelques rendez-vous d exemple au compte de démonstration
  // pour que la page « MES RENDEZ-VOUS » ne soit pas vide.
  static Future<void> ajouterExemples(String email) async {
    if (_liste.any((r) => r.emailCliente == email)) return;
    final aujourdhui = FormatDate.dateSeule(DateTime.now());
    DateTime dans(int jours, String creneau) =>
        FormatDate.combiner(aujourdhui.add(Duration(days: jours)), creneau);

    await ajouter(emailCliente: email, idPrestation: 'tr-01',
        idCoiffeuse: 'amelia', dateHeure: dans(8, '14:00'), prix: 120);
    await ajouter(emailCliente: email, idPrestation: 'so-01',
        idCoiffeuse: 'imelda', dateHeure: dans(2, '12:00'), prix: 80);
    await ajouter(emailCliente: email, idPrestation: 'pe-01',
        idCoiffeuse: 'imelda', dateHeure: dans(-12, '9:00'), prix: 100);
    await ajouter(emailCliente: email, idPrestation: 'tr-02',
        idCoiffeuse: 'amelia', dateHeure: dans(-40, '14:00'), prix: 150);
  }
}