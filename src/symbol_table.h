#ifndef SYMBOL_TABLE_H
#define SYMBOL_TABLE_H

typedef enum { T_INCONNU, T_ENTIER, T_REEL, T_CHAINE, T_BOOLEEN } Type;

int ajouter_symbole(const char *nom);
void typer_symboles(Type type);
Type type_symbole(const char *nom);
int existe_symbole(const char *nom);
const char *nom_type(Type type);
void afficher_table(void);

#endif