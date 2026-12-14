import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// Sauvegarde des données sur l'appareil (fichiers locaux, en JSON).
///
/// Les listes (comptes, rendez-vous) sont transformées en texte JSON
/// avec jsonEncode, puis relues avec jsonDecode au démarrage.
class StockageLocal {
  static late SharedPreferences _preferences;

  /// À appeler une seule fois dans main(), avant runApp().
  static Future<void> initialiser() async {
    _preferences = await SharedPreferences.getInstance();
  }

  /// Lit une liste d'objets JSON (liste vide si rien n'est enregistré).
  static List<Map<String, dynamic>> lireListe(String cle) {
    final texte = _preferences.getString(cle);
    if (texte == null) return [];
    final liste = jsonDecode(texte) as List<dynamic>;
    return liste.cast<Map<String, dynamic>>();
  }

  static Future<void> ecrireListe(
      String cle, List<Map<String, dynamic>> liste) async {
    await _preferences.setString(cle, jsonEncode(liste));
  }

  static String? lireTexte(String cle) => _preferences.getString(cle);

  static Future<void> ecrireTexte(String cle, String valeur) async {
    await _preferences.setString(cle, valeur);
  }

  static Future<void> supprimer(String cle) async {
    await _preferences.remove(cle);
  }
}