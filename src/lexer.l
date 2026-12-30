%option noyywrap yylineno
%{
 #include <string.h>
#include <stdio.h>
#include "parser.tab.h"
int erreurs_lex = 0;
int demo = 0;
#define T(nom, tok) do { if (demo) printf("Ligne %d : %s(%s)\n", yylineno, nom, yytext); return tok; } while (0)
%}
%%
"Algorithme"             { T("ALGORITHME", ALGORITHME); }
"Variables"              { T("VARIABLES", VARIABLES); }
"Debut"                  { T("DEBUT", DEBUT); }
"Fin"                    { T("FIN", FIN); }
"Si"                     { T("SI", SI); }
"Alors"                  { T("ALORS", ALORS); }
"SinonSi"                { T("SINONSI", SINONSI); }
"Sinon"                  { T("SINON", SINON); }
"FinSi"                  { T("FINSI", FINSI); }
"ET"                     { T("ET", ET); }
"OU"                     { T("OU", OU); }
"NON"                    { T("NON", NON); }
"Entier"                 { T("TYPE_ENTIER", TYPE_ENTIER); }
"Reel"                   { T("TYPE_REEL", TYPE_REEL); }
"Lire"                   { T("LIRE", LIRE); }
"Ecrire"                 { T("ECRIRE", ECRIRE); }
"<-"                     { T("AFFECTATION", AFFECTATION); }
">="                     { T("SUP_EGAL", SUP_EGAL); }
"<="                     { T("INF_EGAL", INF_EGAL); }
"<>"                     { T("DIFFERENT", DIFFERENT); }
">"                      { T("SUP", '>'); }
"<"                      { T("INF", '<'); }
"="                      { T("EGAL", '='); }
";"                      { T("POINT_VIRGULE", ';'); }
":"                      { T("DEUX_POINTS", ':'); }
","                      { T("VIRGULE", ','); }
"("                      { T("PAREN_OUVRANTE", '('); }
")"                      { T("PAREN_FERMANTE", ')'); }
[0-9]+"."[0-9]+          { T("REEL", NB_REEL); }
[0-9]+                   { T("ENTIER", NB_ENTIER); }
\"[^\"\n]*\"             { T("CHAINE", CHAINE); }
[A-Za-z_][A-Za-z0-9_]*   { yylval.texte = strdup(yytext); T("IDENTIFIANT", IDENTIFIANT); }
[ \t\r\n]+               { }
.                        { printf("Ligne %d : erreur lexicale, caractere interdit %s\n", yylineno, yytext); erreurs_lex++; }
%%