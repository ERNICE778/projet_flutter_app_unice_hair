import 'package:flutter/material.dart';

import '../constantes/routes_app.dart';
import '../services/service_compte.dart';
import '../theme/couleurs.dart';
import '../theme/styles_texte.dart';
import '../utilitaires/validateurs.dart';
import '../widgets/bouton_dore.dart';
import '../widgets/champ_texte.dart';
import '../widgets/logo_unice.dart';

/// Page d'inscription (capture fournie), aux couleurs du Figma.
class PageInscription extends StatefulWidget {
  const PageInscription({super.key});

  @override
  State<PageInscription> createState() => _PageInscriptionState();
}

class _PageInscriptionState extends State<PageInscription> {
  final _cleFormulaire = GlobalKey<FormState>();
  final _nom = TextEditingController();
  final _email = TextEditingController();
  final _motDePasse = TextEditingController();
  final _confirmation = TextEditingController();
  bool _chargement = false;

  @override
  void dispose() {
    _nom.dispose();
    _email.dispose();
    _motDePasse.dispose();
    _confirmation.dispose();
    super.dispose();
  }

  Future<void> _sInscrire() async {
    if (!_cleFormulaire.currentState!.validate()) return;

    setState(() => _chargement = true);
    final erreur = await ServiceCompte.inscription(
        _nom.text, _email.text, _motDePasse.text);
    if (!mounted) return;
    setState(() => _chargement = false);

    if (erreur != null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(erreur)));
      return;
    }
    // Compte créé : on ouvre la page principale et on vide la pile
    Navigator.pushNamedAndRemoveUntil(
        context, RoutesApp.principale, (route) => false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 20),
            child: Form(
              key: _cleFormulaire,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Center(child: LogoUnice(largeur: 140)),
                  const SizedBox(height: 12),
                  // Pastille « INSCRIPTION » brun rosé
                  Center(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 32, vertical: 12),
                      decoration: BoxDecoration(
                        color: CouleursApp.brunRose,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Text(
                        'INSCRIPTION',
                        style: StylesTexte.titrePage.copyWith(
                          color: CouleursApp.blanc,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  ChampTexte(
                    libelle: 'Nom complet',
                    controleur: _nom,
                    validateur: Validateurs.nomComplet,
                    icone: Icons.person_outline,
                  ),
                  const SizedBox(height: 14),
                  ChampTexte(
                    libelle: 'Adresse e-mail',
                    controleur: _email,
                    clavier: TextInputType.emailAddress,
                    validateur: Validateurs.email,
                    icone: Icons.mail_outline,
                  ),
                  const SizedBox(height: 14),
                  ChampTexte(
                    libelle: 'Mot de passe',
                    controleur: _motDePasse,
                    motDePasse: true,
                    validateur: Validateurs.motDePasse,
                    icone: Icons.lock_outline,
                  ),
                  const SizedBox(height: 14),
                  ChampTexte(
                    libelle: 'Confirmer le mot de passe',
                    controleur: _confirmation,
                    motDePasse: true,
                    validateur: (valeur) =>
                        Validateurs.confirmation(valeur, _motDePasse.text),
                    icone: Icons.lock_outline,
                    dernierChamp: true,
                    onValider: (_) => _sInscrire(),
                  ),
                  const SizedBox(height: 28),
                  Center(
                    child: BoutonDore(
                      texte: 'Inscription',
                      largeur: 200,
                      chargement: _chargement,
                      onPressed: _sInscrire,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text('Vous avez déjà un compte ?',
                      textAlign: TextAlign.center,
                      style: StylesTexte.normal.copyWith(fontSize: 16)),
                  const SizedBox(height: 8),
                  Center(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: CouleursApp.or, width: 1.5),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 30, vertical: 12),
                      ),
                      // Retour à la page de connexion
                      onPressed: () => Navigator.pop(context),
                      child: Text('Se connecter',
                          style: StylesTexte.gras
                              .copyWith(color: CouleursApp.brun)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}