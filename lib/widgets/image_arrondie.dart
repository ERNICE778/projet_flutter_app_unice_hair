import 'package:flutter/material.dart';

/// Image du dossier assets avec des coins arrondis (facultatifs).
class ImageArrondie extends StatelessWidget {
  const ImageArrondie({
    super.key,
    required this.chemin,
    this.largeur,
    this.hauteur,
    this.arrondi = 0,
    this.alignement = Alignment.center,
  });

  final String chemin;
  final double? largeur;
  final double? hauteur;
  final double arrondi;

  /// Partie de la photo gardée quand elle est recadrée.
  final Alignment alignement;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(arrondi),
      child: Image.asset(
        chemin,
        width: largeur,
        height: hauteur,
        fit: BoxFit.cover,
        alignment: alignement,
      ),
    );
  }
}