/// Une catégorie de prestations (onglets de la page Services).
class Categorie {
  const Categorie(this.nom, this.image);

  /// Nom affiché : « Tresses ».
  final String nom;

  /// Image de la catégorie (page d'accueil).
  final String image;

  static const Categorie tresses =
      Categorie('Tresses', 'assets/images/categories/tresses.jpg');
  static const Categorie perruques =
      Categorie('Perruques', 'assets/images/categories/perruques.jpg');
  static const Categorie soins =
      Categorie('Soins', 'assets/images/categories/soins.jpg');

  /// Les trois catégories, dans l'ordre des onglets.
  static const List<Categorie> toutes = [tresses, perruques, soins];
}