import 'package:flutter/material.dart';

import '../theme/couleurs.dart';
import '../theme/styles_texte.dart';

// Barre « pied de page » de la maquette : quatre cercles à contour brun.
// Le cercle de l'onglet actif est rempli en doré.
class BarreNavigation extends StatelessWidget {
  const BarreNavigation({
    super.key,
    required this.indexActif,
    required this.onChoix,
  });

  // 0 = Accueil, 1 = Services, 2 = RDV, 3 = Profil.
  final int indexActif;
  final ValueChanged<int> onChoix;

  static const List<IconData> _icones = [
    Icons.home_outlined,
    Icons.content_cut,
    Icons.calendar_month_outlined,
    Icons.person_outline,
  ];
  static const List<String> _libelles = ['ACCUEIL', 'SERVICES', 'RDV', 'PROFIL'];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: CouleursApp.blanc,
        border: Border(top: BorderSide(color: Color(0x14000000))),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 6),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              for (var i = 0; i < _icones.length; i++)
                _ElementNavigation(
                  icone: _icones[i],
                  libelle: _libelles[i],
                  actif: i == indexActif,
                  onTap: () => onChoix(i),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

// Un cercle avec son icône et son libellé.
class _ElementNavigation extends StatelessWidget {
  const _ElementNavigation({
    required this.icone,
    required this.libelle,
    required this.actif,
    required this.onTap,
  });

  final IconData icone;
  final String libelle;
  final bool actif;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 50,
            height: 52,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: actif ? CouleursApp.or : CouleursApp.blanc,
              border: Border.all(
                color: actif ? CouleursApp.brunRose : CouleursApp.brun,
                width: 2.2,
              ),
            ),
            child: Icon(icone, color: CouleursApp.brun, size: 26),
          ),
          const SizedBox(height: 4),
          Text(
            libelle,
            style: StylesTexte.petit.copyWith(
              fontSize: 12,
              fontWeight: actif ? FontWeight.w700 : FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}