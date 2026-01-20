%{
#include "y.tab.h"
%}

%%
^0[01]*0$      { return VALID; }
^1[01]*1$      { return VALID; }
.              { return INVALID; }
%%

int yywrap() {
    return 1;
}

