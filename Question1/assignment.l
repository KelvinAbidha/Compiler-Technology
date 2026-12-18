
%{
#include <stdio.h>

int found = 0;
int input_received = 0;
%}

%%
"abc" {
    printf("ABC");
    found = 1;
    input_received = 1;
}

.|\n {
    ECHO;
    input_received = 1;
}
%%

int main() {
    printf("Enter text (Ctrl+D to end):\n");

    yylex();

    printf("\n");

    if (!input_received) {
        fprintf(stderr, "Error: No input provided!\n");
        return 1;
    }

    if (!found) {
        fprintf(stderr, "Warning: The pattern 'abc' was not found.\n");
    } else {
        printf("Success: Replacement completed.\n");
    }

    return 0;
}

int yywrap() {
    return 1;
}
