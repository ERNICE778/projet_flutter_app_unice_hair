import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'constantes/routes_app.dart';
import 'pages/page_connexion.dart';
import 'pages/page_inscription.dart';
import 'pages/page_principale.dart';
import 'theme/couleurs.dart';
import 'theme/theme_app.dart';

/// Widget racine : thème, langue française et routes nommées.
class ApplicationUniceHair extends StatelessWidget {
  const ApplicationUniceHair({super.key, required this.estConnectee});

  /// Si une session est enregistrée, on ouvre directement l'accueil.
  final bool estConnectee;

  /// Largeur maximale de l'application (largeur d'un grand téléphone).
  static const double largeurMax = 480;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Unice Hair',
      debugShowCheckedModeBanner: false,
      theme: ThemeApp.clair,
      // Langue française (calendrier, boutons des boîtes de dialogue...)
      locale: const Locale('fr', 'FR'),
      supportedLocales: const [Locale('fr', 'FR')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      // Sur un grand écran (Web, Windows), l'application garde une largeur
      // de téléphone au centre, comme dans la maquette Figma, au lieu
      // d'étirer les cartes et les photos sur toute la fenêtre.
      builder: (context, child) => Container(
        color: CouleursApp.orClair,
        alignment: Alignment.center,
        child: SizedBox(
          width: largeurMax,
          child: child,
        ),
      ),
      initialRoute: estConnectee ? RoutesApp.principale : RoutesApp.connexion,
      routes: {
        RoutesApp.connexion: (context) => const PageConnexion(),
        RoutesApp.inscription: (context) => const PageInscription(),
        RoutesApp.principale: (context) => const PagePrincipale(),
      },
    );
  }
}