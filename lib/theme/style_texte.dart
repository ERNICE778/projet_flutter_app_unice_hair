import 'package:flutter/material.dart';

import 'couleurs.dart';

/// Styles de texte utilisés dans toute l'application (police Inter).
class StylesTexte {
  static const String police = 'Inter';

  /// Titres de page : « DATE & HEURE », « MES RENDEZ-VOUS ».
  static const TextStyle titrePage = TextStyle(
    fontFamily: police,
    fontSize: 21,
    fontWeight: FontWeight.w600,
    color: CouleursApp.noir,
    letterSpacing: 0.5,
  );

  /// Titres de section : « Nos Prestations », « NOS COIFFEUSES ».
  static const TextStyle titreSection = TextStyle(
    fontFamily: police,
    fontSize: 17,
    fontWeight: FontWeight.w700,
    color: CouleursApp.noir,
  );

  static const TextStyle normal = TextStyle(
    fontFamily: police,
    fontSize: 15,
    color: CouleursApp.noir,
  );

  static const TextStyle gras = TextStyle(
    fontFamily: police,
    fontSize: 15,
    fontWeight: FontWeight.w700,
    color: CouleursApp.noir,
  );

  static const TextStyle petit = TextStyle(
    fontFamily: police,
    fontSize: 13,
    color: CouleursApp.noir,
  );

  /// Texte des boutons dorés : « SUIVANT », « CONFIRMER ».
  static const TextStyle bouton = TextStyle(
    fontFamily: police,
    fontSize: 16,
    fontWeight: FontWeight.w700,
    color: CouleursApp.noir,
    letterSpacing: 0.3,
  );

  /// Texte brun de l'encadré « Informations » (page de détail).
  static const TextStyle info = TextStyle(
    fontFamily: police,
    fontSize: 16,
    fontWeight: FontWeight.w500,
    color: CouleursApp.brun,
  );
}