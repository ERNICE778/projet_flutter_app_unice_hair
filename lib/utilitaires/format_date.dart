/* Fonctions pour afficher les dates  comme dans la maquette
 (« 22 Octobre 2026 », « Jeudi 14:00 », « 22 OCT »). */


class FormatDate {
  static const List<String> mois = [
    'janvier', 'février', 'mars', 'avril', 'mai', 'juin',
    'juillet', 'août', 'septembre', 'octobre', 'novembre', 'décembre',
  ];

  static const List<String> moisCourts = [
    'JANV', 'FÉVR', 'MARS', 'AVR', 'MAI', 'JUIN',
    'JUIL', 'AOÛT', 'SEPT', 'OCT', 'NOV', 'DÉC',
  ];

  /// DateTime.weekday : 1 = lundi ... 7 = dimanche.
  static const List<String> jours = [
    'lundi', 'mardi', 'mercredi', 'jeudi', 'vendredi', 'samedi', 'dimanche',
  ];

  /// Met la première lettre en majuscule : « octobre » → « Octobre ».
  static String majuscule(String texte) {
    if (texte.isEmpty) return texte;
    return texte[0].toUpperCase() + texte.substring(1);
  }

  /// « 22 Octobre 2026 »
  static String dateComplete(DateTime d) {
    return '${d.day} ${majuscule(mois[d.month - 1])} ${d.year}';
  }

  /// « DÉCEMBRE 2026 » (en-tête du calendrier)
  static String moisAnnee(DateTime d) {
    return '${mois[d.month - 1].toUpperCase()} ${d.year}';
  }

  /// « OCT » (pastille de date)
  static String moisCourt(DateTime d) => moisCourts[d.month - 1];

  /// « Jeudi »
  static String jour(DateTime d) => majuscule(jours[d.weekday - 1]);

  /// « 09:00 »
  static String heure(DateTime d) {
    final h = d.hour.toString().padLeft(2, '0');
    final m = d.minute.toString().padLeft(2, '0');
    return '$h:$m';
  }

  /// « 14h:00 » (format du récapitulatif de la maquette)
  static String heureRecap(DateTime d) {
    return '${d.hour}h:${d.minute.toString().padLeft(2, '0')}';
  }

  /// Durée lisible : 5 → « 5h », 1.5 → « 1h30 »
  static String duree(double heures) {
    final h = heures.floor();
    final m = ((heures - h) * 60).round();
    if (m == 0) return '${h}h';
    return '${h}h${m.toString().padLeft(2, '0')}';
  }

  /// La date sans l'heure (à minuit).
  static DateTime dateSeule(DateTime d) => DateTime(d.year, d.month, d.day);

  static bool memeJour(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  /// Combine un jour et un créneau « 14:00 ».
  static DateTime combiner(DateTime jour, String creneau) {
    final parties = creneau.split(':');
    return DateTime(jour.year, jour.month, jour.day, int.parse(parties[0]),
        int.parse(parties[1]));
  }

  /// Retrouve le créneau « 9:00 » d'une date.
  static String creneauDe(DateTime d) {
    return '${d.hour}:${d.minute.toString().padLeft(2, '0')}';
  }
}