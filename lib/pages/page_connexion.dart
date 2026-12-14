import 'package:flutter/material.dart';

import '../constantes/infos_salon.dart';
import '../constantes/routes_app.dart';
import '../services/service_compte.dart';
import '../theme/couleurs.dart';
import '../theme/styles_texte.dart';
import '../utilitaires/validateurs.dart';
import '../widgets/bouton_dore.dart';
import '../widgets/champ_texte.dart';
import '../widgets/logo_unice.dart';

/// Page de connexion (capture fournie), aux couleurs du Figma.
class PageConnexion extends StatefulWidget {
  const PageConnexion({super.key});

  @override
  State<PageConnexion> createState() => _PageConnexionState();
}

class _PageConnexionState extends State<PageConnexion> {
  final _cleFormulaire = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _motDePasse = TextEditingController();
  bool _chargement = false;

  @override
  void dispose() {
    _email.dispose();
    _motDePasse.dispose();
    super.dispose();
  }

  Future<void> _seConnecter() async {
    // Vérifie tous les champs du formulaire (validateurs)
    if (!_cleFormulaire.currentState!.validate()) return;

    setState(() => _chargement = true);
    final erreur = await ServiceCompte.connexion(_email.text, _motDePasse.text);
    if (!mounted) return;
    setState(() => _chargement = false);

    if (erreur != null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(erreur)));
      return;
    }
    // Connexion réussie : la page principale remplace la page de connexion
    Navigator.pushReplacementNamed(context, RoutesApp.principale);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
            child: Form(
              key: _cleFormulaire,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Center(child: LogoUnice(largeur: 210)),
                  const SizedBox(height: 4),
                  Text(
                    InfosSalon.sousTitre,
                    textAlign: TextAlign.center,
                    style: StylesTexte.normal.copyWith(
                      fontSize: 18,
                      color: CouleursApp.brun,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Connectez-vous pour prendre\nrendez-vous',
                    textAlign: TextAlign.center,
                    style: StylesTexte.normal.copyWith(color: Colors.black87),
                  ),
                  const SizedBox(height: 24),
                  ChampTexte(
                    libelle: 'Adresse e-mail',
                    controleur: _email,
                    clavier: TextInputType.emailAddress,
                    validateur: Validateurs.email,
                    icone: Icons.mail_outline,
                  ),
                  const SizedBox(height: 18),
                  ChampTexte(
                    libelle: 'Mot de passe',
                    controleur: _motDePasse,
                    motDePasse: true,
                    validateur: Validateurs.motDePasse,
                    icone: Icons.lock_outline,
                    dernierChamp: true,
                    onValider: (_) => _seConnecter(),
                  ),
                  const SizedBox(height: 32),
                  Center(
                    child: BoutonDore(
                      texte: 'Connexion',
                      largeur: 200,
                      chargement: _chargement,
                      onPressed: _seConnecter,
                    ),
                  ),
                  const SizedBox(height: 28),
                  Text('Pas encore de compte ?',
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
                            horizontal: 36, vertical: 12),
                      ),
                      // Route nommée vers la page d'inscription
                      onPressed: () =>
                          Navigator.pushNamed(context, RoutesApp.inscription),
                      child: Text("S'inscrire",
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