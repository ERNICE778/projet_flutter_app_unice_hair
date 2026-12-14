import '../donnees/coiffeuses.dart';
import '../donnees/prestations_perruques.dart';
import '../donnees/prestations_soins.dart';
import '../donnees/prestations_tresses.dart';
import '../modeles/categorie.dart';
import '../modeles/coiffeuse.dart';
import '../modeles/prestation.dart';

/// Accès aux prestations et aux coiffeuses (lecture seule).
class Catalogue {
  /// Les 72 prestations (onglet « Tout »).
  static final List<Prestation> toutes = [
    ...prestationsTresses,
    ...prestationsPerruques,
    ...prestationsSoins,
  ];

  static List<Coiffeuse> get coiffeuses => listeCoiffeuses;

  /// Prestations d'une catégorie (null = toutes).
  static List<Prestation> parCategorie(Categorie? categorie) {
    if (categorie == null) return toutes;
    return toutes.where((p) => p.categorie == categorie).toList();
  }

  /// Recherche sans tenir compte des majuscules et des accents
  /// (barre « Rechercher un soin .... » de l'accueil).
  static List<Prestation> rechercher(String texte, {Categorie? categorie}) {
    final recherche = _simplifier(texte.trim());
    final liste = parCategorie(categorie);
    if (recherche.isEmpty) return liste;
    return liste.where((p) {
      return _simplifier(p.nom).contains(recherche) ||
          _simplifier(p.categorie.nom).contains(recherche) ||
          _simplifier(p.description).contains(recherche);
    }).toList();
  }

  static Prestation? prestationParId(String id) {
    for (final p in toutes) {
      if (p.id == id) return p;
    }
    return null;
  }

  static Coiffeuse? coiffeuseParId(String id) {
    for (final c in listeCoiffeuses) {
      if (c.id == id) return c;
    }
    return null;
  }

  /// Met en minuscules et retire les accents : « Kératine » → « keratine ».
  static String _simplifier(String texte) {
    const avec = 'àâäéèêëîïôöùûüçœ’';
    const sans = 'aaaeeeeiioouuuco\'';
    var resultat = texte.toLowerCase();
    for (var i = 0; i < avec.length; i++) {
      resultat = resultat.replaceAll(avec[i], sans[i]);
    }
    return resultat;
  }
}