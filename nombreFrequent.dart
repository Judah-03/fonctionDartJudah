int trouverLePlusFrequent(List<int> nombres) {
  if (nombres.isEmpty) {
    throw Exception("La liste ne peut pas être vide");
  }

  // Utilisation d'une Map pour compter les occurrences : {nombre: fréquence}
  Map<int, int> occurrences = {};

  for (var n in nombres) {
    occurrences[n] = (occurrences[n] ?? 0) + 1;
  }

  int nombreLePlusFrequent = nombres[0];
  int maxOccurrences = 0;

  // Recherche du nombre avec la fréquence la plus élevée
  occurrences.forEach((nombre, count) {
    if (count > maxOccurrences) {
      maxOccurrences = count;
      nombreLePlusFrequent = nombre;
    }
  });

  return nombreLePlusFrequent;
}

void main() {
  List<int> maListe = [1, 3, 2, 3, 4, 1, 3, 5, 2];

  print("Le nombre le plus fréquent est : ${trouverLePlusFrequent(maListe)}");
}
