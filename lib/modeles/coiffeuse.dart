// Une coiffeuse du salon (section « NOS COIFFEUSES »).

class Coiffeuse {
  const Coiffeuse({
    required this.id,
    required this.nom,
    required this.photo,
    required this.specialite,
  });

  final String id;
  final String nom;
  final String photo;
  final String specialite;
}