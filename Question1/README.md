# assignment1_2: Recognize “abc”

## How It Works
### Definitions Section  
    (%{ ... %}). Includes the standard C input/output header (stdio.h) so printf() can be used.
### Rules Section (%% ... %%)  
	"abc" { printf("ABC"); } — Matches the exact string "abc" and outputs "ABC".
	.|\n { ECHO; } — Matches any single character (.) or a newline (\n) and copies it straight to the output using the built-in ECHO macro.
### Subroutines Section
	main() starts the lexical analyzer by calling yylex().
	yywrap() returns 1 to tell the scanner to stop when it reaches the end of the input (EOF).


## Compile and Run

```bash
flex program.l
cc lex.yy.c -o program
./program
```

Because yywrap() is explicitly defined , you do not need to link the -lfl flag during compilation.

## Example

Input:

```text
abc xyz
```

Output:

```text
ABC xyz
```
