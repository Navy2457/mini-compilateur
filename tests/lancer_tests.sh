#!/bin/bash
cd "$(dirname "$0")"
reussis=0; total=0
for f in valides/*.algo invalides/*.algo; do
    case "$f" in
        valides/*)       attendu="ALGORITHME VALIDE" ;;
        invalides/lex_*) attendu="Analyse lexicale : ECHEC" ;;
        invalides/syn_*) attendu="Analyse syntaxique : ECHEC" ;;
        invalides/sem_*) attendu="Analyse semantique : ECHEC" ;;
    esac
    total=$((total+1))
    if ../compilateur < "$f" | grep -qx "$attendu"; then
        reussis=$((reussis+1)); echo "OK     $f"
    else
        echo "ECHEC  $f"
    fi
done
echo "$reussis / $total tests reussis"