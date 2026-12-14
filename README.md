# spiderlex

Compiler Design Lab programs (Lex and Yacc).

| # | File | Description |
|---|------|-------------|
| 1 | program1.l | Count vowels and consonants |
| 2 | program2.l | Count + and - operators |
| 3 | program3.l | Count characters, words, spaces, lines in a file |
| 4 | program4.l | Separate comment lines |
| 5 | program5.l | Check validity of expression |
| 6 | program6.l | Simple or complex sentence |
| 7 | program7.l | Copy one file to another |
| 8 | program8.l | Count integers and floating-point numbers |
| 9 | program9.y | Valid identifier |
| 10 | program10.y | Valid expression |
| 11 | program11.y | Pattern A^nB^n |
| 12 | program12.y | Arithmetic calculator |
| 13 | program13.y | Evaluate mathematical expression |

## Run (Lex)
    lex program1.l && cc lex.yy.c -o p1 && ./p1

## Run (Yacc)
    yacc program9.y && cc y.tab.c -o p9 && ./p9

## Lex and YACC Execution Commands

### 1. Lex Program Execution (Ubuntu)

```bash
flex prg1.l
gcc lex.yy.c -o prg1 -lfl
./prg1
```

### 2. YACC Program Execution (Ubuntu)

```bash
bison -dy prg9.y
gcc y.tab.c -o prg9
./prg9
```

### 3. Lex + YACC Program Execution (Ubuntu)

```bash
bison -dy prg9.y
flex prg9.l
gcc lex.yy.c y.tab.c -o prg9 -lfl
./prg9
```

### 4. Install Required Packages

```bash
sudo apt update
sudo apt install flex bison gcc -y
```
