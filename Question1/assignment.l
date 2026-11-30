%{
#include <stdio.h>
%}

%%
"abc"   { printf("ABC"); }
.|\n    { ECHO; }  /* Print all other characters as they are */
%%

int main() {
    yylex();
    return 0;
}

int yywrap() {
    return 1;
}
