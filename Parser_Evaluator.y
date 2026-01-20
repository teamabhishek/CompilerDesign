%{
#include <stdio.h>
#include <stdlib.h>
int yyerror(char* msg);
%}

%token NUMBER
%left '+' '-'
%left '*' '/'

%%
S: expression{
             printf("result=%d\n",$1);
             exit(0);
             }
             ;
expression : expression '+' expression    { $$ = $1 + $3; }
           | expression '-' expression    { $$ = $1 - $3; }
           | expression '*' expression    { $$ = $1 * $3; }
           | expression '/' expression    { $$ = $1 / $3; }
           | '(' expression ')'           { $$ = $2; }
           | NUMBER                       { $$ = $1; }
           ;

%%

int yyerror(char* msg) {
    printf("Error: %s\n", msg);
    return 0;
}

int main() {
    printf("Enter the expression: ");
    yyparse();
}


