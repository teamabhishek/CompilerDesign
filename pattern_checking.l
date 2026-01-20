%{
#include "y.tab.h"
%}

%%
^aaaaaaaaa[a]*b$        { return VALID; }
.		       {return INVALID;}
%%

int yywrap() {
    return 1;
}

