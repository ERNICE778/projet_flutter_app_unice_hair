import 'package:flutter/material.dart';

import 'couleurs.dart';
import 'styles_texte.dart';

/// Thème global passé au MaterialApp.
class ThemeApp {
  static ThemeData get clair {
    return ThemeData(
      useMaterial3: true,
      fontFamily: StylesTexte.police,
      scaffoldBackgroundColor: CouleursApp.blanc,
      colorScheme: ColorScheme.fromSeed(
        seedColor: CouleursApp.or,
        primary: CouleursApp.brun,
        secondary: CouleursApp.or,
        surface: CouleursApp.blanc,
        error: CouleursApp.erreur,
      ),
      // Messages en bas de l'écran (SnackBar) en brun
      snackBarTheme: const SnackBarThemeData(
        backgroundColor: CouleursApp.brun,
        contentTextStyle: TextStyle(
          fontFamily: StylesTexte.police,
          color: CouleursApp.blanc,
        ),
        behavior: SnackBarBehavior.floating,
      ),
      // Boîtes de dialogue blanches avec un contour doré
      dialogTheme: DialogThemeData(
        backgroundColor: CouleursApp.blanc,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: CouleursApp.or, width: 1.5),
        ),
      ),
      textSelectionTheme: const TextSelectionThemeData(
        cursorColor: CouleursApp.brun,
        selectionColor: CouleursApp.orClair,
        selectionHandleColor: CouleursApp.brun,
      ),
      progressIndicatorTheme:
          const ProgressIndicatorThemeData(color: CouleursApp.or),
    );
  }
}