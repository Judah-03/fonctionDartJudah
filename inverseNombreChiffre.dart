String transformerChaine(String entree) {
  List<String> chiffres = entree
      .split('')
      .where((char) => RegExp(r'[0-9]').hasMatch(char))
      .toList();
  List<String> chiffresInverses = chiffres.reversed.toList();

  int indexChiffre = 0;
  StringBuffer resultat = StringBuffer();

  for (int i = 0; i < entree.length; i++) {
    String char = entree[i];

    if (RegExp(r'[a-z]').hasMatch(char)) {
      resultat.write(char.toUpperCase());
    } else if (RegExp(r'[A-Z]').hasMatch(char)) {
      // Lettre majuscule -> Minuscule
      resultat.write(char.toLowerCase());
    } else if (RegExp(r'[0-9]').hasMatch(char)) {
      resultat.write(chiffresInverses[indexChiffre]);
      indexChiffre++;
    } else {
      resultat.write(char);
    }
  }

  return resultat.toString();
}

void main() {
  String test = "Ab12#c3";
  print("Résultat : ${transformerChaine(test)}");
}
