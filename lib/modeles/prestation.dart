import 'categorie.dart';

/// Une prestation du salon (ex. « Braids/Long »).
class Prestation {
  const Prestation({
    required this.id,
    required this.nom,
    required this.categorie,
    required this.dureeHeures,
    required this.prix,
    required this.note,
    required this.description,
    required this.image,
    this.galerie = const [],
  });

  final String id;
  final String nom;
  final Categorie categorie;

  /// Durée en heures (5 pour « 5h », 1.5 pour « 1h30 »).
  final double dureeHeures;

  /// Prix en dollars.
  final int prix;

  /// Évaluation sur 5 (« ⭐ 4.8 »).
  final double note;

  final String description;

  /// Chemin de l'image principale (dossier assets).
  final String image;

  /// Photos affichées sur la page de détail (sinon l'image principale).
  final List<String> galerie;
}