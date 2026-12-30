#include <stdio.h>
#include <string.h>
#include "symbol_table.h"

#define MAX 200

static struct { char nom[64]; Type type; } table[MAX];
static int nb = 0;

static int chercher(const char *nom) {
    for (int i = 0; i < nb; i++)
        if (strcmp(table[i].nom, nom) == 0) return i;
    return -1;
}

int ajouter_symbole(const char *nom) {
    if (chercher(nom) >= 0 || nb == MAX) return 0;
    snprintf(table[nb].nom, sizeof table[nb].nom, "%s", nom);
    table[nb].type = T_INCONNU;
    nb++;
    return 1;
}

void typer_symboles(Type type) {
    for (int i = 0; i < nb; i++)
        if (table[i].type == T_INCONNU) table[i].type = type;
}

int existe_symbole(const char *nom) { return chercher(nom) >= 0; }

Type type_symbole(const char *nom) {
    int i = chercher(nom);
    return i < 0 ? T_INCONNU : table[i].type;
}

const char *nom_type(Type type) {
    const char *noms[] = { "inconnu", "Entier", "Reel", "Chaine", "Booleen" };
    return noms[type];
}

void afficher_table(void) {
    printf("Table des symboles :\n");
    for (int i = 0; i < nb; i++)
        printf("  %s : %s\n", table[i].nom, nom_type(table[i].type));
}