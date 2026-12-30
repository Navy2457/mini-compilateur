# Mini-compilateur - Projet 2 : structures conditionnelles (Groupe 22)

Ce programme vérifie un algorithme écrit en pseudo-code (lexique, syntaxe, sémantique)
et répond VALIDE ou INVALIDE. Il ne l'exécute pas.

## 1. Installation (Ubuntu, une seule fois)

    sudo apt update
    sudo apt install flex bison gcc make git python3 python3-tk

## 2. Récupérer le projet

    git clone https://github.com/Navy2457/mini-compilateur.git ~/mini-compilateur

Le dépôt est public

## 3. Se placer dans le dossier et compiler

Toutes les commandes suivantes se lancent depuis le dossier du projet.

    cd ~/mini-compilateur
    make

Si le projet est dans un autre dossier, remplacer `~/mini-compilateur` par son chemin.

## 4. Lancer dans le terminal

Vérifier un algorithme :

    ./compilateur < tests/valides/admission.algo

Afficher les tokens :

    ./compilateur -t < tests/valides/admission.algo

Vérifier son propre fichier :

    ./compilateur < chemin/vers/mon_fichier.algo

Lancer les 15 tests :

    bash tests/lancer_tests.sh

## 5. Interface graphique (fenêtre)

    cd ~/mini-compilateur
    make
    /usr/bin/python3 interface.py

Écrire ou ouvrir un algorithme, puis cliquer sur « Vérifier » ou « Voir les tokens ».

## 6. Interface web (navigateur)

    cd ~/mini-compilateur
    make
    python3 web.py

Ouvrir ensuite http://localhost:8000 dans le navigateur.
Laisser le terminal ouvert pendant l'utilisation. Pour arrêter : Ctrl+C.

## 7. Limites

- Pas d'opérations arithmétiques ni de nombres négatifs.
- L'analyse s'arrête à la première erreur de syntaxe.