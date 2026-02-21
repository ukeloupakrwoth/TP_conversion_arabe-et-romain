import 'dart:io';

// Fonction 1 : Arabe → Romain
String arabeRomain(int nombre) {
  var table = {
    1000: "M",
    900: "CM",
    500: "D",
    400: "CD",
    100: "C",
    90: "XC",
    50: "L",
    40: "XL",
    10: "X",
    9: "IX",
    5: "V",
    4: "IV",
    1: "I"
  };

  String resultat = "";

  table.forEach((valeur, symbole) {
    while (nombre >= valeur) {
      resultat += symbole;
      nombre -= valeur;
    }
  });

  return resultat;
}

// Fonction 2 : Romain → Arabe
int romainArabe(String romain) {
  Map<String, int> valeurs = {
    "M": 1000,
    "D": 500,
    "C": 100,
    "L": 50,
    "X": 10,
    "V": 5,
    "I": 1
  };

  int total = 0;

  for (int i = 0; i < romain.length; i++) {
    int valeurActuelle = valeurs[romain[i]]!;
    int valeurSuivante =
        (i + 1 < romain.length) ? valeurs[romain[i + 1]]! : 0;

    if (valeurActuelle < valeurSuivante) {
      total -= valeurActuelle;
    } else {
      total += valeurActuelle;
    }
  }

  return total;
}

// Fonction principale (test)
void main() {
  print("Entrez un nombre arabe : ");
  int nombre = int.parse(stdin.readLineSync()!);

  String resultatRomain = arabeRomain(nombre);
  print("Equivalent romain : $resultatRomain");

  print("\nEntrez un nombre romain : ");
  String romain = stdin.readLineSync()!;

  int resultatArabe = romainArabe(romain);
  print("Equivalent arabe : $resultatArabe");
}
