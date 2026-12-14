// Compte d'une cliente (créé sur la page d'inscription).
class Utilisatrice {
  const Utilisatrice({
    required this.nomComplet,
    required this.email,
    required this.motDePasse,
    this.adresse = '',
    this.telephone = '',
  });

  final String nomComplet;
  final String email;

  // Projet de démonstration : le mot de passe est gardé localement.
  final String motDePasse;
  final String adresse;
  final String telephone;

  Utilisatrice copier({String? nomComplet, String? adresse, String? telephone}) {
    return Utilisatrice(
      nomComplet: nomComplet ?? this.nomComplet,
      email: email,
      motDePasse: motDePasse,
      adresse: adresse ?? this.adresse,
      telephone: telephone ?? this.telephone,
    );
  }

  Map<String, dynamic> versJson() {
    return {
      'nomComplet': nomComplet,
      'email': email,
      'motDePasse': motDePasse,
      'adresse': adresse,
      'telephone': telephone,
    };
  }

  static Utilisatrice depuisJson(Map<String, dynamic> json) {
    return Utilisatrice(
      nomComplet: json['nomComplet'],
      email: json['email'],
      motDePasse: json['motDePasse'],
      adresse: json['adresse'] ?? '',
      telephone: json['telephone'] ?? '',
    );
  }
}