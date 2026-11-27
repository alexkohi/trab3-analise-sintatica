%{ 
#include <stdio.h>
#include <stdlib.h>
#include "analex.c" 
%}

%token NUM 
%token ID 
%token STRING
%token CHAR_LIT
%token INT
%token FLOAT
%token CHAR
%token VOID
%token IF 
%token ELSE
%token ENDIF
%token FOR
%token WHILE
%token DO
%token RETURN
%token GE
%token LE
%token EQ
%token NE
%token AND
%token OR
%token NOT


%nonassoc LOWER_THAN_ELSE
%nonassoc ELSE


%left OR
%left AND
%left EQ NE
%left '<' '>' LE GE
%left '+' '-'
%left '*' '/' '%'
%right NOT UMINUS

%start ProgL

%%

ProgL : Prog { printf("Sem erros sintáticos\n"); }
      ;


Prog : ListaDeclGlobal
     ;

ListaDeclGlobal : DeclGlobal ListaDeclGlobal
                | DeclGlobal
                ;

DeclGlobal : Tipo ID '(' ListaParamOpc ')' Bloco
           | Tipo ID '(' ListaParamOpc ')' ';'
           | Tipo RestoListaVar ';'
           ;


Tipo : INT
     | FLOAT
     | CHAR
     | VOID
     ;


ListaParamOpc : 
              | ListaParam
              ;

ListaParam : Param ',' ListaParam
           | Param
           ;

Param : Tipo ID DimensoesParam
      | VOID
      ;

DimensoesParam : 
               | '[' ']' DimensoesParam
               | '[' NUM ']' DimensoesParam
               ;


Bloco : '{' ListaCmdOpc '}'
      ;

ListaCmdOpc : 
            | Cmd ListaCmdOpc
            ;


Cmd : DeclVar ';'
    | Atrib ';'
    | ChamadaFunc ';'
    | CmdIf
    | CmdWhile
    | CmdDoWhile
    | CmdFor
    | CmdReturn
    | Bloco
    | ';'
    ;


DeclVar : Tipo ListaVar
        ;

ListaVar : ItemVar ',' ListaVar
         | ItemVar
         ;


RestoListaVar : ID DimensoesVar
              | ID '=' Exp
              | ID DimensoesVar ',' ListaVar
              | ID '=' Exp ',' ListaVar
              ;

ItemVar : ID DimensoesVar
        | ID '=' Exp
        ;

DimensoesVar : /* vazio */
             | '[' Exp ']' DimensoesVar
             ;


Atrib : ID '=' Exp
      | ID AcessoVetor '=' Exp
      ;

AcessoVetor : '[' Exp ']'
            | '[' Exp ']' AcessoVetor
            ;


ChamadaFunc : ID '(' ListaArgsOpc ')'
            ;

ListaArgsOpc : /* vazio */
             | ListaArgs
             ;

ListaArgs : Exp ',' ListaArgs
          | Exp
          ;


CmdIf : IF '(' Exp ')' Cmd ENDIF
      | IF '(' Exp ')' Cmd ELSE Cmd ENDIF
      ;
      ;

CmdWhile : WHILE '(' Exp ')' Cmd
         ;

CmdDoWhile : DO Cmd WHILE '(' Exp ')' ';'
           ;

CmdFor : FOR '(' InitForOpc ';' ExpOpc ';' AtribOpc ')' Cmd
       ;

InitForOpc : /* vazio */
           | Atrib
           | DeclVar
           ;

ExpOpc : /* vazio */
       | Exp
       ;

AtribOpc : /* vazio */
         | Atrib
         ;

CmdReturn : RETURN ';'
          | RETURN Exp ';'
          ;


Exp : Exp '+' Exp
    | Exp '-' Exp
    | Exp '*' Exp
    | Exp '/' Exp
    | Exp '%' Exp
    | Exp '>' Exp
    | Exp '<' Exp
    | Exp GE Exp
    | Exp LE Exp
    | Exp EQ Exp
    | Exp NE Exp
    | Exp AND Exp
    | Exp OR Exp
    | NOT Exp
    | '-' Exp %prec UMINUS
    | '(' Exp ')'
    | NUM
    | STRING
    | CHAR_LIT
    | ID
    | ID AcessoVetor
    | ChamadaFunc
    ;

%%  

int main(int argc, char **argv) {     
    if (argc < 2) {
        printf("Uso: ./sint <arquivo.c>\n");
        return 1;
    }
    yyin = fopen(argv[1], "r");
    if (!yyin) {
        printf("Erro ao abrir o arquivo %s\n", argv[1]);
        return 1;
    }
    yyparse();      
    fclose(yyin);
    return 0;
}