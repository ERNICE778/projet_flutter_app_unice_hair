import 'package:flutter/material.dart';

import 'application.dart';
import 'services/service_compte.dart';
import 'services/service_rendez_vous.dart';
import 'services/stockage_local.dart';

/// Point d'entrée : charge les données enregistrées (comptes, session,
/// rendez-vous) avant d'afficher l'application.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await StockageLocal.initialiser();
  await ServiceCompte.charger();
  ServiceRendezVous.charger();

  // Rendez-vous d'exemple pour le compte de démonstration.
  await ServiceRendezVous.ajouterExemples(ServiceCompte.compteDemo.email);

  runApp(ApplicationUniceHair(estConnectee: ServiceCompte.estConnectee));
}