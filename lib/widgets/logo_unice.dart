import 'package:flutter/material.dart';

/// Logo Unice Hair (couronne dorée) du fichier Figma.
class LogoUnice extends StatelessWidget {
  const LogoUnice({super.key, this.largeur = 230});

  final double largeur;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/logo/unice_hair_logo.png',
      width: largeur,
      fit: BoxFit.contain,
    );
  }
}