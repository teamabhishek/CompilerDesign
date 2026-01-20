%{
#include <stdio.h>
int vowelCount = 0;
int consonantCount = 0;
%}

%%
[aAeEiIoOuU]    { vowelCount++; }
[a-zA-Z]        { consonantCount++; }
.               {}
%%

int main() {
    yylex();
    printf("Vowel count: %d\n", vowelCount);
    printf("Consonant count: %d\n", consonantCount);
}

int yywrap()
{return 1;}