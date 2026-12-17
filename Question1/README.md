# Assignment 1.2: Recognize "abc" (Flex Lexical Analyzer)

A simple **Flex** lexical analyzer that scans standard input, converts every exact occurrence of the lowercase substring `"abc"` to uppercase `"ABC"`, and echoes all other characters unchanged.

---

## How It Works

A Flex specification file (`.l`) is divided into three sections separated by `%%`:

1. **Definitions Section (`%{ ... %}`)**  
   Includes the standard C I/O header (`<stdio.h>`) so `printf()` is available inside action blocks.

2. **Rules Section (`%% ... %%`)**  
   Defines pattern–action pairs evaluated against the input stream:

| Pattern | Action | Description |
| :--- | :--- | :--- |
| `"abc"` | `{ printf("ABC"); }` | Matches the exact string `"abc"` and prints `"ABC"`. |
| `.\|\n` | `{ ECHO; }` | Matches any other single character (`.`) or newline (`\n`) and copies it straight to `stdout` using Flex's built-in `ECHO` macro. |

3. **User Subroutines Section**  
   * `main()` — Entry point that invokes `yylex()` to start scanning input.
   * `yywrap()` — Returns `1` to signal that there is no further input to scan upon reaching `EOF`.

---

## Prerequisites

Make sure **Flex** and a **C compiler** (e.g., `gcc` or `cc`) are installed:

```bash
flex --version
cc --version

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
