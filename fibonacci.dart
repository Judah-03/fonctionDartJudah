import 'dart:io';

void main() {
  // 1. Demander la saisie de n à l'utilisateur
  stdout.write("Entrez le nombre de termes (n) : ");
  String? input = stdin.readLineSync();

  if (input != null && int.tryParse(input) != null) {
    int n = int.parse(input);

    if (n <= 0) {
      print("Veuillez entrer un entier positif.");
    } else {
      print("Les $n premiers termes de la suite de Fibonacci sont :");
      genererFibonacci(n);
    }
  } else {
    print("Saisie invalide. Veuillez entrer un nombre entier.");
  }
}

void genererFibonacci(int n) {
  int t1 = 0;
  int t2 = 1;

  for (int i = 1; i <= n; i++) {
    stdout.write("$t1 ");

    // Calcul du terme suivant
    int suivant = t1 + t2;
    t1 = t2;
    t2 = suivant;
  }
  print(""); // Saut de ligne final
}
