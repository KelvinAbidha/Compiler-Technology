# Assignment 1 (i): Word Count and Total Word Size

## Question

Write a LEX specification file to count the number of words in a file and their total size.

## Files

| File | Description |
|------|-------------|
| `assignment1.l` | LEX specification (the answer) |
| `README.md` | This document |

## Approach

- A **word** is one or more letters, matched by the pattern `[a-zA-Z]+`.
- For every word matched:
  - `word_count` is increased by 1.
  - `total_size` is increased by `yyleng` (the length of the matched word).
- All other characters (spaces, digits, punctuation, newlines) are matched by `.|\n` and ignored.
- `main()` opens the file given on the command line (or reads standard input if none is given), calls `yylex()`, then prints both totals.
- `yywrap()` returns `1` so scanning stops at end of input.

## Source Code

```lex
%{
#include <stdio.h>
int word_count = 0;   /* number of words */
int total_size = 0;   /* total characters in all words */
%}

%%
[a-zA-Z]+   { word_count++; total_size += yyleng; }
.|\n        { /* ignore everything else */ }
%%

int main(int argc, char *argv[]) {
    if (argc > 1) {
        yyin = fopen(argv[1], "r");
        if (yyin == NULL) {
            perror("Cannot open file");
            return 1;
        }
    }
    yylex();
    printf("Number of words: %d\n", word_count);
    printf("Total size of words (characters): %d\n", total_size);
    return 0;
}

int yywrap() {
    return 1;
}
```

## Requirements

- `flex`
- `gcc`

Install on Ubuntu/Debian:

```bash
sudo apt install flex gcc
```

## Compile and Run

```bash
flex assignment1.l
gcc lex.yy.c -o assignment1
./assignment1 input.txt
```

To read from standard input instead (end with `Ctrl+D`):

```bash
./assignment1
```

## Sample Run

**input.txt**

```
Hello world, this is Lex!
It has 3 lines and 12 words.
```

**Output**

```
Number of words: 10
Total size of words (characters): 37
```

The 10 words are `Hello`(5) `world`(5) `this`(4) `is`(2) `Lex`(3) `It`(2) `has`(3) `lines`(5) `and`(3) `words`(5), giving 37 characters. The numbers `3` and `12` are ignored.

## Notes

- Only letters count as part of a word, so `don't` is counted as 2 words (`don`, `t`).
- No `-lfl` flag is needed because `main()` and `yywrap()` are defined in the file.
