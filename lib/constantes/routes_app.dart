/* Noms des routes de l'application (navigation nommée vue en cours).

Les pages qui ont besoin de données (détail d'une prestation,
récapitulatif...) sont ouvertes avec MaterialPageRoute en passant
les données dans leur constructeur.*/


class RoutesApp {
  static const String connexion = '/connexion';
  static const String inscription = '/inscription';

  // Page principale avec la barre de navigation du bas.
  // Argument facultatif : le numéro de l'onglet à ouvrir (int).
  static const String principale = '/principale';
}