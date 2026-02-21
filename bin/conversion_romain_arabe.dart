import 'dart:io';

// ==========================
// Arabe → Romain
// ==========================
String arabeRomain(int nombre) {
  if (nombre < 1 || nombre > 3999) {
    return "Erreur : la limite de nombre est juste 3999, veuillez taper un autre nombre.";
  }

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

// ==========================
// Romain → Arabe
// ==========================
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
  romain = romain.toUpperCase();

  for (int i = 0; i < romain.length; i++) {
    if (!valeurs.containsKey(romain[i])) {
      return -1; // caractère invalide
    }

    int valeurActuelle = valeurs[romain[i]]!;
    int valeurSuivante =
        (i + 1 < romain.length && valeurs.containsKey(romain[i + 1]))
            ? valeurs[romain[i + 1]]!
            : 0;

    if (valeurActuelle < valeurSuivante) {
      total -= valeurActuelle;
    } else {
      total += valeurActuelle;
    }
  }

  if (total < 1 || total > 3999) {
    return -1;
  }

  return total;
}

// ==========================
// MAIN
// ==========================
void main() {
  print("Entrez un nombre (arabe ou romain) entre 1 et 3999 :");
  String? input = stdin.readLineSync();

  if (input == null || input.isEmpty) {
    print("Entrée invalide.");
    return;
  }

  // Vérifie si c'est un nombre arabe
  int? nombre = int.tryParse(input);

  if (nombre != null) {
    // Cas : nombre arabe
    print("Romain : ${arabeRomain(nombre)}");
  } else {
    // Cas : nombre romain
    int resultat = romainArabe(input);

    if (resultat == -1) {
      print("Erreur : nombre romain invalide ou hors limite (1-3999).");
    } else {
      print("Arabe : $resultat");
    }
  }
}