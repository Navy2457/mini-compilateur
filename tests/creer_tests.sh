#!/bin/bash
cd "$(dirname "$0")"
rm -f invalides/caractere.algo invalides/sans_finsi.algo invalides/non_declaree.algo

# prog fichier "declarations" "instructions"
prog() { printf 'Algorithme Test\nVariables\n    %s\nDebut\n    %s\nFin\n' "$2" "$3" > "$1.algo"; }

D='a : Entier; b : Reel;'
prog valides/simple "$D" 'Si a > 0 Alors Ecrire("positif"); FinSi;'
prog valides/sinon "$D" 'Lire(a); Si a = 0 Alors Ecrire("nul"); Sinon Ecrire(a); FinSi;'
prog valides/imbrique "$D" 'Si a > 0 Alors Si b < 2.5 Alors b <- a; FinSi; FinSi;'
prog valides/logique "$D" 'Si NON (a = 1) OU a > 2 ET b <> 3 Alors Ecrire(b); FinSi;'

prog invalides/lex_arobase "$D" 'a <- 1 @;'
prog invalides/lex_diese "$D" '# a <- 1;'
prog invalides/lex_dollar "$D" 'a $ <- 1;'

prog invalides/syn_finsi "$D" 'Si a > 0 Alors Ecrire(a);'
prog invalides/syn_sinon "$D" 'Sinon Ecrire(a);'
prog invalides/syn_pv "$D" 'a <- 1'

prog invalides/sem_non_declaree "$D" 'x <- 5;'
prog invalides/sem_double 'a : Entier; a : Reel;' 'a <- 1;'
prog invalides/sem_chaine "$D" 'Si "texte" >= 10 Alors Ecrire(a); FinSi;'
prog invalides/sem_affectation "$D" 'a <- 2.5;'
echo "Tests crees."