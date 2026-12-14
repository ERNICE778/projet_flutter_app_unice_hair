// Validateurs des formulaires (connexion, inscription, profil).
//Chaque fonction retourne un message d'erreur, ou null si tout va bien.

class Validateurs {
  static final RegExp _formatEmail = RegExp(r'^[\w.+-]+@[\w-]+(\.[\w-]+)+$');

  // Caractères invisibles qu'un copier-coller peut ajouter (espaces,
  // espace insécable, espace de largeur nulle...).
  static final RegExp _caracteresInvisibles = RegExp(
    '[\\s\u00A0\u00AD\u180E\u200B-\u200F\u202A-\u202E\u2060-\u2064\uFEFF]',
  );

  // Nettoie une adresse e-mail : retire les caractères invisibles
  // et met tout en minuscules.
  static String normaliserEmail(String? valeur) {
    return (valeur ?? '').replaceAll(_caracteresInvisibles, '').toLowerCase();
  }

  static String? obligatoire(String? valeur, String champ) {
    if (valeur == null || valeur.trim().isEmpty) {
      return '$champ est obligatoire';
    }
    return null;
  }

  static String? nomComplet(String? valeur) {
    final erreur = obligatoire(valeur, 'Le nom');
    if (erreur != null) return erreur;
    if (valeur!.trim().length < 3) return 'Le nom est trop court';
    return null;
  }

  static String? email(String? valeur) {
    final email = normaliserEmail(valeur);
    final erreur = obligatoire(email, "L'adresse e-mail");
    if (erreur != null) return erreur;
    if (!_formatEmail.hasMatch(email)) return 'Adresse e-mail invalide';
    return null;
  }

  static String? motDePasse(String? valeur) {
    final erreur = obligatoire(valeur, 'Le mot de passe');
    if (erreur != null) return erreur;
    if (valeur!.length < 6) return 'Au moins 6 caractères';
    return null;
  }

  static String? confirmation(String? valeur, String motDePasse) {
    final erreur = obligatoire(valeur, 'La confirmation');
    if (erreur != null) return erreur;
    if (valeur != motDePasse) return 'Les mots de passe ne correspondent pas';
    return null;
  }

  static String? telephone(String? valeur) {
    final erreur = obligatoire(valeur, 'Le téléphone');
    if (erreur != null) return erreur;
    final chiffres = valeur!.replaceAll(RegExp(r'\D'), '');
    if (chiffres.length < 10) return 'Numéro de téléphone invalide';
    return null;
  }
}