import 'dart:math';

int plusGrandeDifferenceConsecutive(List<int> nombres) {
  // Une liste avec moins de 2 éléments n'a pas de nombres consécutifs
  if (nombres.length < 2) {
    return 0;
  }

  int maxDiff = 0;

  for (int i = 0; i < nombres.length - 1; i++) {
    // Calcul de la différence absolue entre l'élément actuel et le suivant
    int diffActuelle = (nombres[i] - nombres[i + 1]).abs();

    // Mise à jour du maximum si la différence actuelle est plus grande
    if (diffActuelle > maxDiff) {
      maxDiff = diffActuelle;
    }
  }

  return maxDiff;
}

void main() {
  List<int> maListe = [10, 2, 5, 12, 7];
  print(
    "La plus grande différence consécutive est : ${plusGrandeDifferenceConsecutive(maListe)}",
  );
}
