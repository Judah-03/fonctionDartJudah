void main() {
  List<int> nombres = [2, 4, 6, 3, 1, 5];
  int cible = 7;

  List<List<int>> resultats = trouverPaires(nombres, cible);

  print("Input : $nombres, $cible");
  print("Output : $resultats");
}

List<List<int>> trouverPaires(List<int> liste, int sommeCible) {
  List<List<int>> paires = [];
  // Set pour stocker les nombres déjà vus (recherche en O(1))
  Set<int> vus = {};

  for (int nombre in liste) {
    // Calcul du complément nécessaire pour atteindre la somme
    int complement = sommeCible - nombre;

    // Si le complément est déjà dans le Set, on a une paire
    if (vus.contains(complement)) {
      paires.add([complement, nombre]);
    }

    // On ajoute le nombre actuel au Set pour les prochaines itérations
    vus.add(nombre);
  }

  return paires;
}
