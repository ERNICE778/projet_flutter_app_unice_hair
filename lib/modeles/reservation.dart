import 'coiffeuse.dart';
import 'prestation.dart';

/// Réservation en cours de création : elle passe de la page
/// « DATE & HEURE » à la page « RÉCAPITULATIF DE LA RÉSERVATION ».
class Reservation {
  const Reservation({
    required this.prestation,
    required this.coiffeuse,
    required this.dateHeure,
  });

  final Prestation prestation;
  final Coiffeuse coiffeuse;
  final DateTime dateHeure;
}