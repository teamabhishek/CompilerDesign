%{
#include <stdio.h>

void yyerror(const char *s) {
    printf("%s\n", s);
}

extern int yylex();
%}

%token VALID INVALID

%%
start: VALID { printf("Valid string\n"); }
     | INVALID { printf("Invalid string\n"); }
     ;
%%

int main() {
    printf("Input String: ");
    yyparse();
    return 0;
}

