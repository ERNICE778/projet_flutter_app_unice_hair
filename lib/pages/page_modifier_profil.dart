import 'package:flutter/material.dart';

import '../services/service_compte.dart';
import '../utilitaires/validateurs.dart';
import '../widgets/bouton_dore.dart';
import '../widgets/champ_texte.dart';
import '../widgets/entete_page.dart';

/// Formulaire de modification du profil (lien « >modifier » de la maquette).
/// Renvoie true à la page Profil quand les données ont changé.
class PageModifierProfil extends StatefulWidget {
  const PageModifierProfil({super.key});

  @override
  State<PageModifierProfil> createState() => _PageModifierProfilState();
}

class _PageModifierProfilState extends State<PageModifierProfil> {
  final _cleFormulaire = GlobalKey<FormState>();
  final _nom = TextEditingController();
  final _adresse = TextEditingController();
  final _telephone = TextEditingController();
  bool _enregistrement = false;

  @override
  void initState() {
    super.initState();
    // On pré-remplit le formulaire avec les données actuelles.
    final utilisatrice = ServiceCompte.utilisatriceConnectee!;
    _nom.text = utilisatrice.nomComplet;
    _adresse.text = utilisatrice.adresse;
    _telephone.text = utilisatrice.telephone;
  }

  @override
  void dispose() {
    _nom.dispose();
    _adresse.dispose();
    _telephone.dispose();
    super.dispose();
  }

  Future<void> _enregistrer() async {
    if (!_cleFormulaire.currentState!.validate()) return;
    setState(() => _enregistrement = true);
    await ServiceCompte.modifierProfil(_nom.text, _adresse.text, _telephone.text);
    if (!mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Profil mis à jour.')));
    Navigator.pop(context, true); // true = le profil a changé
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const EntetePage(titre: 'MODIFIER MON PROFIL'),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(26, 8, 26, 16),
                child: Form(
                  key: _cleFormulaire,
                  child: Column(
                    children: [
                      ChampTexte(
                        libelle: 'Nom complet',
                        controleur: _nom,
                        validateur: Validateurs.nomComplet,
                        icone: Icons.person_outline,
                      ),
                      const SizedBox(height: 16),
                      ChampTexte(
                        libelle: 'Adresse',
                        controleur: _adresse,
                        validateur: (valeur) =>
                            Validateurs.obligatoire(valeur, "L'adresse"),
                        icone: Icons.home_outlined,
                      ),
                      const SizedBox(height: 16),
                      ChampTexte(
                        libelle: 'Téléphone',
                        controleur: _telephone,
                        clavier: TextInputType.phone,
                        validateur: Validateurs.telephone,
                        icone: Icons.phone_outlined,
                        dernierChamp: true,
                        onValider: (texte) => _enregistrer(),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(40, 6, 40, 16),
              child: BoutonDore(
                texte: 'ENREGISTRER',
                largeur: double.infinity,
                chargement: _enregistrement,
                onPressed: _enregistrer,
              ),
            ),
          ],
        ),
      ),
    );
  }
}