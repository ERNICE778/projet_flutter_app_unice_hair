import 'package:flutter/material.dart';

import '../modeles/categorie.dart';
import '../widgets/barre_navigation.dart';
import 'page_accueil.dart';
import 'page_mes_rendez_vous.dart';
import 'page_profil.dart';
import 'page_services.dart';

/// Page principale : affiche l'onglet choisi dans la barre du bas
/// (ACCUEIL, SERVICES, RDV, PROFIL).
class PagePrincipale extends StatefulWidget {
  const PagePrincipale({super.key});

  @override
  State<PagePrincipale> createState() => _PagePrincipaleState();
}

class _PagePrincipaleState extends State<PagePrincipale> {
  int _onglet = 0;
  bool _argumentsLus = false;

  // Filtres transmis à l'onglet Services depuis l'accueil.
  Categorie? _categorie;
  String _recherche = '';

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Onglet demandé par la route nommée (ex. après une réservation → RDV).
    if (!_argumentsLus) {
      final arguments = ModalRoute.of(context)?.settings.arguments;
      if (arguments is int) _onglet = arguments;
      _argumentsLus = true;
    }
  }

  void _choisirOnglet(int index) {
    setState(() => _onglet = index);
  }

  void _ouvrirServices(Categorie? categorie, String recherche) {
    setState(() {
      _categorie = categorie;
      _recherche = recherche;
      _onglet = 1;
    });
  }

  Widget _pageActive() {
    switch (_onglet) {
      case 1:
        return PageServices(
          // La clé recrée la page quand le filtre change.
          key: ValueKey('services-${_categorie?.nom}-$_recherche'),
          categorieDepart: _categorie,
          rechercheDepart: _recherche,
        );
      case 2:
        return PageMesRendezVous(onReserver: () => _ouvrirServices(null, ''));
      case 3:
        return const PageProfil();
      default:
        return PageAccueil(
          ouvrirServices: _ouvrirServices,
          ouvrirRendezVous: () => _choisirOnglet(2),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pageActive(),
      bottomNavigationBar: BarreNavigation(
        indexActif: _onglet,
        onChoix: (index) {
          // Revenir sur Services par la barre réinitialise les filtres.
          if (index == 1) {
            _ouvrirServices(null, '');
          } else {
            _choisirOnglet(index);
          }
        },
      ),
    );
  }
}