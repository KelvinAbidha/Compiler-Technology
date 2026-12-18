# ICS 2401: Compiler Construction – Assignment I

A group repository containing **Flex (LEX)** lexical analyzer specifications for **ICS 2401 (Compiler Construction)**. Each question is organized into its own directory with its source file and a dedicated `README.md` covering how it works, build steps, and sample input/output.

---

## Repository Structure

| Question | Description | Folder |
| :--- | :--- | :--- |
| **1 (i)** | Count the number of words in a file and compute their total size | [`q1_i/`](q1_i/) |
| **1 (ii)** | Accept English words and replace every occurrence of `abc` with `ABC` | [`q1_ii/`](q1_ii/) |
| **2** | Recognize a given set of verbs (`is`, `am`, `are`, `were`, `was`, `be`, `being`, `been`, `do`, `does`, `did`, `will`, `would`, `should`, `can`, `could`, `has`, `have`, `had`, `go`) | [`q2/`](q2/) |

> Open the `README.md` inside each folder for the code breakdown, exact filenames, and sample input/output.

---

## Prerequisites

You need **Flex** and **GCC** installed on your system.

**Ubuntu / Debian / WSL**

    sudo apt update
    sudo apt install flex gcc

**macOS**

    xcode-select --install
    brew install flex

**Windows**  
Use **WSL (Ubuntu)** with the Ubuntu commands above, or install `flex` and `gcc` via **MSYS2** or **Cygwin**.

Verify your installation:

    flex --version
    gcc --version

---

## General Build & Run Pattern

All assignments follow the same compilation workflow. Navigate into the target question's directory, then run:

    flex <file>.l
    gcc lex.yy.c -o <name>
    ./<name>

* Type your input and press **Ctrl + D** to send EOF (Linux, macOS, WSL).
* On Windows **Command Prompt**, press **Ctrl + Z**, then **Enter**.
* Refer to each folder's `README.md` for the exact `.l` source filename and output binary name.
