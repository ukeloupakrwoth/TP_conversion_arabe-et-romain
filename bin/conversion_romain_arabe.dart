import 'package:conversion_romain_arabe/conversion_romain_arabe.dart';

include <iostream>;
include "../Lib/conversion.h";

using namespace std;

int main()
{
    int nombre;
    String romain;

    cout << "Entrez un nombre arabe : ";
    cin >> nombre;

    String resultatRomain = arabeRomain(nombre);
    cout << "Equivalent romain : " << resultatRomain << endl;

    cout << "\nEntrez un nombre romain : ";
    cin >> romain;

    int resultatArabe = romainArabe(romain);
    cout << "Equivalent arabe : " << resultatArabe << endl;

    return 0;
}



