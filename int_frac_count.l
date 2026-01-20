%{
#include <stdio.h>

int positiveIntCount = 0;
int negativeIntCount = 0;
int positiveFracCount = 0;
int negativeFracCount = 0;
%}

DIGIT       [0-9]
INT         {DIGIT}+
FRAC        {DIGIT}*\.{DIGIT}+

%%

-{INT}      { negativeIntCount++;}
               
{INT}       { positiveIntCount++; }

-{FRAC}     { negativeFracCount++; } /* Negative fraction */
{FRAC}      { positiveFracCount++; } /* Positive fraction */

.           ; /* Ignore other characters */

%%

int main() {
   
    yyin= fopen("sample.txt","r");
    yylex();

    printf("Positive integers: %d\n", positiveIntCount);
    printf("Negative integers: %d\n", negativeIntCount);
    printf("Positive fractions: %d\n", positiveFracCount);
    printf("Negative fractions: %d\n", negativeFracCount);

}

int yywrap()
{
    return 1;
}

