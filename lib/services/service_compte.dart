import '../modeles/utilisatrice.dart';
import '../utilitaires/validateurs.dart';
import 'stockage_local.dart';


/* Gère les comptes : inscription, connexion, profil et déconnexion.
  Les comptes sont gardés dans une liste en mémoire, puis enregistrés
  avec StockageLocal. Les pages appellent setState() après une
  modification pour se reconstruire.*/

class ServiceCompte {
  static const String _cleComptes = 'comptes';
  static const String _cleSession = 'session';

  /// Compte de démonstration (données de la page « MON PROFIL »).
  static const Utilisatrice compteDemo = Utilisatrice(
    nomComplet: 'Miss Ernice Kenna',
    email: 'demo@unicehair.com',
    motDePasse: 'unice123',
    adresse: 'Warden Avenue, Scarborough',
    telephone: '+1 (742) 237-1555',
  );

  static final List<Utilisatrice> _comptes = [];
  static Utilisatrice? utilisatriceConnectee;

  static bool get estConnectee => utilisatriceConnectee != null;

  /// Charge les comptes et la session enregistrés.
  static Future<void> charger() async {
    _comptes.clear();
    for (final json in StockageLocal.lireListe(_cleComptes)) {
      _comptes.add(Utilisatrice.depuisJson(json));
    }
    if (_comptes.isEmpty) {
      _comptes.add(compteDemo);
      await _sauvegarder();
    }
    final email = StockageLocal.lireTexte(_cleSession);
    utilisatriceConnectee = email == null ? null : _chercher(email);
  }

  static Utilisatrice? _chercher(String email) {
    final e = Validateurs.normaliserEmail(email);
    for (final compte in _comptes) {
      if (compte.email == e) return compte;
    }
    return null;
  }

  static Future<void> _sauvegarder() async {
    final liste = _comptes.map((c) => c.versJson()).toList();
    await StockageLocal.ecrireListe(_cleComptes, liste);
  }

  /// Retourne un message d'erreur, ou null si la connexion réussit.
  static Future<String?> connexion(String email, String motDePasse) async {
    final compte = _chercher(email);
    if (compte == null) return 'Aucun compte avec cette adresse e-mail';
    if (compte.motDePasse != motDePasse) return 'Mot de passe incorrect';
    utilisatriceConnectee = compte;
    await StockageLocal.ecrireTexte(_cleSession, compte.email);
    return null;
  }

  /// Ajoute un compte puis connecte la cliente.
  static Future<String?> inscription(
      String nomComplet, String email, String motDePasse) async {
    if (_chercher(email) != null) {
      return 'Un compte existe déjà avec cet e-mail';
    }
    final compte = Utilisatrice(
      nomComplet: nomComplet.trim(),
      email: Validateurs.normaliserEmail(email),
      motDePasse: motDePasse,
    );
    _comptes.add(compte);
    await _sauvegarder();
    utilisatriceConnectee = compte;
    await StockageLocal.ecrireTexte(_cleSession, compte.email);
    return null;
  }

  /// Modifie le nom, l'adresse et le téléphone de la cliente connectée.
  static Future<void> modifierProfil(
      String nomComplet, String adresse, String telephone) async {
    final actuelle = utilisatriceConnectee;
    if (actuelle == null) return;
    final modifiee = actuelle.copier(
      nomComplet: nomComplet.trim(),
      adresse: adresse.trim(),
      telephone: telephone.trim(),
    );
    final index = _comptes.indexWhere((c) => c.email == actuelle.email);
    _comptes[index] = modifiee;
    utilisatriceConnectee = modifiee;
    await _sauvegarder();
  }

  /// Supprime le compte de la cliente connectée.
  static Future<void> supprimerCompte() async {
    final actuelle = utilisatriceConnectee;
    if (actuelle == null) return;
    _comptes.removeWhere((c) => c.email == actuelle.email);
    await _sauvegarder();
    await deconnexion();
  }

  static Future<void> deconnexion() async {
    utilisatriceConnectee = null;
    await StockageLocal.supprimer(_cleSession);
  }
}