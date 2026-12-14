import 'package:flutter/material.dart';

import '../theme/couleurs.dart';
import '../theme/styles_texte.dart';

/// Champ de formulaire : libellé au-dessus, contour doré arrondi.
/// Pour un mot de passe, un œil permet d'afficher ou cacher le texte
/// (c'est pourquoi le widget est Stateful).
class ChampTexte extends StatefulWidget {
  const ChampTexte({
    super.key,
    required this.libelle,
    required this.controleur,
    this.validateur,
    this.clavier,
    this.motDePasse = false,
    this.icone,
    this.dernierChamp = false,
    this.onValider,
  });

  final String libelle;
  final TextEditingController controleur;
  final String? Function(String?)? validateur;
  final TextInputType? clavier;
  final bool motDePasse;
  final IconData? icone;

  /// Vrai pour le dernier champ : la touche « Entrée » valide le formulaire.
  final bool dernierChamp;
  final ValueChanged<String>? onValider;

  @override
  State<ChampTexte> createState() => _ChampTexteState();
}

class _ChampTexteState extends State<ChampTexte> {
  bool _cache = true;

  OutlineInputBorder _contour(Color couleur, double epaisseur) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: couleur, width: epaisseur),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.libelle, style: StylesTexte.normal.copyWith(fontSize: 16)),
        const SizedBox(height: 6),
        TextFormField(
          controller: widget.controleur,
          validator: widget.validateur,
          keyboardType: widget.clavier,
          obscureText: widget.motDePasse && _cache,
          textInputAction:
              widget.dernierChamp ? TextInputAction.done : TextInputAction.next,
          onFieldSubmitted: widget.onValider,
          style: StylesTexte.normal,
          decoration: InputDecoration(
            isDense: true,
            filled: true,
            fillColor: CouleursApp.blanc,
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            prefixIcon: widget.icone == null
                ? null
                : Icon(widget.icone, color: CouleursApp.or, size: 20),
            suffixIcon: widget.motDePasse
                ? IconButton(
                    icon: Icon(
                      _cache ? Icons.visibility_off : Icons.visibility,
                      color: CouleursApp.brunRose,
                      size: 20,
                    ),
                    onPressed: () {
                      setState(() {
                        _cache = !_cache;
                      });
                    },
                  )
                : null,
            enabledBorder:
                _contour(CouleursApp.or.withValues(alpha: 0.7), 2),
            focusedBorder: _contour(CouleursApp.brun, 2),
            errorBorder: _contour(CouleursApp.erreur, 1.5),
            focusedErrorBorder: _contour(CouleursApp.erreur, 2),
          ),
        ),
      ],
    );
  }
}