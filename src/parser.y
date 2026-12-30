%{
#include <stdio.h>
#include <string.h>
#include "symbol_table.h"
int yylex(void);
void yyerror(const char *message);
extern int yylineno, erreurs_lex, demo;
int nb_si = 0, erreurs_sem = 0;

static void erreur_sem(const char *message, const char *detail) {
    printf("Ligne %d : erreur semantique, %s %s\n", yylineno, message, detail);
    erreurs_sem++;
}

static Type utiliser(const char *nom) {
    if (!existe_symbole(nom)) { erreur_sem("variable non declaree :", nom); return T_INCONNU; }
    return type_symbole(nom);
}

static int numerique(Type t) { return t == T_ENTIER || t == T_REEL; }

static Type comparer(Type a, Type b, int ordre) {
    if (a == T_INCONNU || b == T_INCONNU) return T_BOOLEEN;
    if (numerique(a) && numerique(b)) return T_BOOLEEN;
    if (!ordre && a == T_CHAINE && b == T_CHAINE) return T_BOOLEEN;
    erreur_sem("comparaison entre types incompatibles :", a == T_CHAINE || b == T_CHAINE ? "Chaine" : "Booleen");
    return T_BOOLEEN;
}

static void exiger_booleen(Type t) {
    if (t != T_BOOLEEN && t != T_INCONNU) erreur_sem("condition attendue, type trouve :", nom_type(t));
}
%}
%define parse.error custom

%code requires { #include "symbol_table.h" }
%union { char *texte; Type type; }

%token ALGORITHME "Algorithme" VARIABLES "Variables" DEBUT "Debut" FIN "Fin"
%token SI "Si" ALORS "Alors" SINONSI "SinonSi" SINON "Sinon" FINSI "FinSi"
%token TYPE_ENTIER "Entier" TYPE_REEL "Reel" LIRE "Lire" ECRIRE "Ecrire"
%token AFFECTATION "<-" CHAINE "chaine"
%token <texte> IDENTIFIANT "identifiant"
%token NB_ENTIER "nombre entier" NB_REEL "nombre reel"
%type <type> expr type

%left OU
%left ET
%right NON
%nonassoc '=' DIFFERENT '<' '>' INF_EGAL SUP_EGAL

%%
programme    : ALGORITHME IDENTIFIANT variables DEBUT instructions FIN ;

variables    : %empty | VARIABLES declarations ;
declarations : declaration | declarations declaration ;
declaration  : liste_noms ':' type ';'        { typer_symboles($3); } ;
liste_noms   : nom | liste_noms ',' nom ;
nom          : IDENTIFIANT  { if (!ajouter_symbole($1)) erreur_sem("double declaration de", $1); } ;
type         : TYPE_ENTIER  { $$ = T_ENTIER; }
             | TYPE_REEL    { $$ = T_REEL; }
             ;

instructions : %empty | instructions instruction ;
instruction  : IDENTIFIANT AFFECTATION expr ';' {
                   Type cible = utiliser($1);
                   if (cible != T_INCONNU && $3 != T_INCONNU && cible != $3
                       && !(cible == T_REEL && $3 == T_ENTIER))
                       erreur_sem("affectation incompatible vers", $1);
               }
             | LIRE '(' IDENTIFIANT ')' ';'   { utiliser($3); }
             | ECRIRE '(' expr ')' ';'
             | condition_si ';'
             ;

condition_si : SI condition ALORS instructions sinon_si sinon FINSI  { nb_si++; } ;
sinon_si     : %empty | sinon_si SINONSI condition ALORS instructions ;
sinon        : %empty | SINON instructions ;
condition    : expr  { exiger_booleen($1); } ;

expr         : expr OU expr        { exiger_booleen($1); exiger_booleen($3); $$ = T_BOOLEEN; }
             | expr ET expr        { exiger_booleen($1); exiger_booleen($3); $$ = T_BOOLEEN; }
             | NON expr            { exiger_booleen($2); $$ = T_BOOLEEN; }
             | expr '=' expr       { $$ = comparer($1, $3, 0); }
             | expr DIFFERENT expr { $$ = comparer($1, $3, 0); }
             | expr '<' expr       { $$ = comparer($1, $3, 1); }
             | expr '>' expr       { $$ = comparer($1, $3, 1); }
             | expr INF_EGAL expr  { $$ = comparer($1, $3, 1); }
             | expr SUP_EGAL expr  { $$ = comparer($1, $3, 1); }
             | '(' expr ')'        { $$ = $2; }
             | IDENTIFIANT         { $$ = utiliser($1); }
             | NB_ENTIER           { $$ = T_ENTIER; }
             | NB_REEL             { $$ = T_REEL; }
             | CHAINE              { $$ = T_CHAINE; }
             ;
%%
void yyerror(const char *message) {
    printf("Ligne %d : %s\n", yylineno, message);
}
static int yyreport_syntax_error(const yypcontext_t *contexte) {
    yysymbol_kind_t attendus[32];
    yysymbol_kind_t recu = yypcontext_token(contexte);
    int n = yypcontext_expected_tokens(contexte, attendus, 32);
    printf("Ligne %d : erreur de syntaxe, ", yylineno);
    if (recu == YYSYMBOL_YYEOF) printf("fin de fichier inattendue");
    else printf("%s inattendu", yysymbol_name(recu));
    for (int i = 0; i < n; i++)
        if (strcmp(yysymbol_name(attendus[i]), "';'") == 0) { attendus[0] = attendus[i]; n = 1; }
    for (int i = 0; i < n; i++)
        printf("%s%s", i == 0 ? ", attendu : " : " ou ", yysymbol_name(attendus[i]));
    printf("\n");
    return 0;
}
int main(int argc, char **argv) {
    if (argc > 1 && strcmp(argv[1], "-t") == 0) {
        demo = 1;
        while (yylex() != 0) { }
        return erreurs_lex > 0;
    }
    int echec = yyparse();
    printf("Analyse lexicale : %s\n", erreurs_lex ? "ECHEC" : "OK");
    printf("Analyse syntaxique : %s\n", echec ? "ECHEC" : "OK");
    if (!echec) {
        printf("Analyse semantique : %s\n", erreurs_sem ? "ECHEC" : "OK");
        printf("Structures Si reconnues : %d\n", nb_si);
        afficher_table();
    }
    int invalide = echec || erreurs_lex || erreurs_sem;
    printf("ALGORITHME %s\n", invalide ? "INVALIDE" : "VALIDE");
    return invalide;
}