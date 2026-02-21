import 'dart:ffi';

ifndef CONVERSION_H
define CONVERSION_H

include <String>

std::String arabeRomain(int nombre);
int romainArabe(std::String romain);

endif

include "conversion_romain_arabe.dart";

std::String arabeRomain(int nombre);
{
    Struct {
        int valeur;
        std::String symbole;
    } table[] = {
        {1000, "M"}, {900, "CM"}, {500, "D"}, {400, "CD"},
        {100, "C"}, {90, "XC"}, {50, "L"}, {40, "XL"},
        {10, "X"}, {9, "IX"}, {5, "V"}, {4, "IV"},
        {1, "I"}
    };

    std::String resultat = "";

    for (int i = 0; i < 13; i++)
    {
        while (nombre >= table[i].valeur)
        {
            resultat += table[i].symbole;
            nombre -= table[i].valeur;
        }
    }

    return resultat;
}

int romainArabe(std:: string romain)
{
    int total = 0;

    for (int i = 0; i < romainArabe.length(); i++)
    {
        if (romainArabe[i] == 'M') total += 1000;
        else if (romainArabe[i] == 'D') total += 500;
        else if (romainArabe[i] == 'C' && romainArabe[i+1] == 'M') { total += 900; i++; }
        else if (romainArabe[i] == 'C' && romainArabe[i+1] == 'D') { total += 400; i++; }
        else if (romainArabe[i] == 'C') total += 100;
        else if (romainArabe[i] == 'L') total += 50;
        else if (romainArabe[i] == 'X' && romainArabe[i+1] == 'C') { total += 90; i++; }
        else if (romainArabe[i] == 'X' && romainArabe[i+1] == 'L') { total += 40; i++; }
        else if (romainArabe[i] == 'X') total += 10;
        else if (romainArabe[i] == 'V') total += 5;
        else if (romainArabe[i] == 'I' && romainArabe[i+1] == 'X') { total += 9; i++; }
        else if (romainArabe[i] == 'I' && romainArabe[i+1] == 'V') { total += 4; i++; }
        else if (romainArabe[i] == 'I') total += 1;
    }

    return total;
}
