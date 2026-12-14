/* Program 9: Yacc program to check for the correctness of a valid identifier */
%{
#include<stdio.h>
#include<ctype.h>
int yylex();
int yyerror(char *s);
%}
%token LETTER DIGIT
%%
s : LETTER A { printf("Valid identifier\n"); }
  ;
A : LETTER A
  | DIGIT A
  |
  ;
%%
int yylex()
{
    int c=getchar();
    if(isalpha(c) || c=='_')
        return LETTER;
    if(isdigit(c))
        return DIGIT;
    if(c=='\n' || c==EOF)
        return 0;
    return c;
}
int yyerror(char *s)
{
    printf("Invalid identifier\n");
    return 0;
}
int main()
{
    printf("Enter an identifier: ");
    yyparse();
    return 0;
}
