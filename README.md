# Mini-compilateur - Projet 2 : structures conditionnelles (Groupe 22)

Verifie un algorithme en pseudo-code : lexique, syntaxe, semantique.

## Installation
    sudo apt install flex bison gcc make git

## Compilation
    make

## Utilisation
    ./compilateur < fichier.algo      # verification
    ./compilateur -t < fichier.algo   # affichage des tokens

## Tests
    bash tests/creer_tests.sh
    bash tests/lancer_tests.sh

## Limites
Pas d'operations arithmetiques ni de nombres negatifs.
Arret a la premiere erreur syntaxique.