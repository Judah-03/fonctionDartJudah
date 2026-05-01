import 'dart:io';

void main() {
  // 1. Demander à l'utilisateur de saisir une phrase
  stdout.write("Entrez une phrase : ");
  String phrase = stdin.readLineSync() ?? "";

  // 2. Appeler la fonction pour compter les voyelles
  int nombreDeVoyelles = compterVoyelles(phrase);

  // 3. Afficher le résultat
  print("Le nombre de voyelles dans votre phrase est : $nombreDeVoyelles");
}

int compterVoyelles(String texte) {
  int compteur = 0;
  // On définit la liste des voyelles (en minuscules)
  String voyelles = "aeiouy";

  // On convertit le texte en minuscules pour ne rien rater
  String texteMinuscule = texte.toLowerCase();

  // On parcourt chaque caractère de la phrase
  for (int i = 0; i < texteMinuscule.length; i++) {
    if (voyelles.contains(texteMinuscule[i])) {
      compteur++;
    }
  }

  return compteur;
}
