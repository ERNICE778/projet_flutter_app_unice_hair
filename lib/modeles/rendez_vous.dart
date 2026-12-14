import '../constantes/infos_salon.dart';

// Un rendez-vous réservé par une cliente.

/*La prestation et la coiffeuse sont gardées par leur identifiant
pour pouvoir enregistrer le rendez-vous en JSON.*/
class RendezVous {
  const RendezVous({
    required this.id,
    required this.emailCliente,
    required this.idPrestation,
    required this.idCoiffeuse,
    required this.dateHeure,
    required this.prix,
    this.remarque = '',
  });

  final String id;
  final String emailCliente;
  final String idPrestation;
  final String idCoiffeuse;
  final DateTime dateHeure;
  final int prix;

  /// Remarque facultative laissée à la coiffeuse.
  final String remarque;

  bool estPasse() => dateHeure.isBefore(DateTime.now());

  /// Date limite : 3 jours avant le rendez-vous.
  DateTime get dateLimite => dateHeure
      .subtract(const Duration(days: InfosSalon.delaiModificationJours));

  /// Règle de la maquette : modifiable ou annulable jusqu'à 3 jours avant.
  /// [maintenant] permet de tester la règle avec une date choisie.
  bool peutEtreModifie([DateTime? maintenant]) {
    return (maintenant ?? DateTime.now()).isBefore(dateLimite);
  }

  /// Copie du rendez-vous avec certaines valeurs changées.
  RendezVous copier({String? idCoiffeuse, DateTime? dateHeure, String? remarque}) {
    return RendezVous(
      id: id,
      emailCliente: emailCliente,
      idPrestation: idPrestation,
      idCoiffeuse: idCoiffeuse ?? this.idCoiffeuse,
      dateHeure: dateHeure ?? this.dateHeure,
      prix: prix,
      remarque: remarque ?? this.remarque,
    );
  }

  /// Conversion en Map pour la sauvegarde JSON.
  Map<String, dynamic> versJson() {
    return {
      'id': id,
      'emailCliente': emailCliente,
      'idPrestation': idPrestation,
      'idCoiffeuse': idCoiffeuse,
      'dateHeure': dateHeure.toIso8601String(),
      'prix': prix,
      'remarque': remarque,
    };
  }

  /// Création d'un rendez-vous à partir d'une Map lue en JSON.
  static RendezVous depuisJson(Map<String, dynamic> json) {
    return RendezVous(
      id: json['id'],
      emailCliente: json['emailCliente'],
      idPrestation: json['idPrestation'],
      idCoiffeuse: json['idCoiffeuse'],
      dateHeure: DateTime.parse(json['dateHeure']),
      prix: json['prix'],
      remarque: json['remarque'] ?? '',
    );
  }
}