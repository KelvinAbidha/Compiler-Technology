# Verb Detector (Lex)

A small Lex/Flex program that reads text from standard input and prints  verb it finds from a fixed list.

## Recognised words

is, am, are, were, was, be, being, been, do, does, did, will, would, should, can, could, has, have, had, go

## How it works

The Lex file has three sections separated by `%%`:

1. Definitions: includes `stdio.h` for `printf`.
2. Rules:
   - The first rule matches any word in the list and prints `Verb: <word>`.
   - The second rule matches any other character or newline and ignores it.
3. User code:
   - `main()` prompts for input and calls `yylex()`.
   - `yywrap()` returns 1 so scanning stops at the end of input.

When two patterns could match at the same position, Lex picks the longest match. This is why `been` is reported as `been` and not as `be`.

## Requirements

- Flex (or Lex)
- GCC (or any C compiler)

On Ubuntu or Debian:

```
sudo apt install flex gcc
```

On Windows, use WinFlex with MinGW, or run it inside WSL.

## Build and run

```
flex verb_detector.l
gcc lex.yy.c -o verb_detector
./verb_detector
```

On Windows with WinFlex:

```
win_flex verb_detector.l
gcc lex.yy.c -o verb_detector.exe
verb_detector.exe
```

`-lfl` is not needed because `yywrap()` is defined in the file.

## Usage

Type or paste text, press Enter, and end input with Ctrl+D (Linux/macOS) or Ctrl+Z then Enter (Windows).

### Example

Input:

```
I am sure they have been here
```

Output:

```
Verb: am
Verb: have
Verb: been
```

