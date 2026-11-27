%{
#include <stdio.h>
#include <stdlib.h>
#include "sint.h"
#include "tabsimb.h"

int linha = 1;

int yyerror(char *s) { 
    printf("%s na linha %d\n", s, linha); 
    return 0;
}
%}

dig   [0-9]
letra [a-zA-Z_]

%%

"int"       { return INT; }
"float"     { return FLOAT; }
"char"      { return CHAR; }
"void"      { return VOID; }
"if"        { return IF; }
"else"      { return ELSE; }
"endif"     { return ENDIF; }
"for"       { return FOR; }
"while"     { return WHILE; }
"do"        { return DO; }
"return"    { return RETURN; }

">="        { return GE; }
"<="        { return LE; }
"=="        { return EQ; }
"!="        { return NE; }
"AND"|"&&"  { return AND; }
"OR"|"||"   { return OR; }
"NOT"|"!"   { return NOT; }

">"         { return '>'; }
"<"         { return '<'; }
"+"         { return '+'; }
"-"         { return '-'; }
"*"         { return '*'; }
"/"         { return '/'; }
"%"         { return '%'; }
"="         { return '='; }
";"         { return ';'; }
","         { return ','; }
"("         { return '('; }
")"         { return ')'; }
"{"         { return '{'; }
"}"         { return '}'; }
"["         { return '['; }
"]"         { return ']'; }

{dig}+("."{dig}+)?       { yylval = atoi(yytext); return NUM; }
\"[^\"\n]*\"             { return STRING; }
\'[^\'\n]\'              { return CHAR_LIT; }

{letra}({letra}|{dig})*  { yylval = insere(yytext); return ID; }

[ \t\r]+                 { /* Ignora espaços, tabs e CR */ }
\n                       { linha++; }
.                        { printf("erro lexico na linha %d - %s\n", linha, yytext); }

%%

#ifndef yywrap
int yywrap() { return 1; }
#endif