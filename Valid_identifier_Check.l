%{
#include <stdio.h>
#include <string.h>
%}

%%
[a-zA-Z_][a-zA-Z0-9_]*   { printf("%s is a valid identifier\n", yytext); }
.           { printf("%s is not a valid identifier\n", yytext); }
%%

int main() {
    printf("Enter a string: ");
    yylex();
    return 0;
}

int yywrap()
{
    return 1;
}

