/* Program 11: Yacc program to check for the pattern A^nB^n */
%{
#include<stdio.h>
int yylex();
int yyerror(char *s);
%}
%%
s : 'A' s 'B'
  |
  ;
%%
int yylex() {
    int c=getchar();
    if(c=='A' || c=='B')
        return c;
    if(c=='\n' || c==EOF)
        return 0;
    return c;
}
int yyerror(char *s) {
    return 0;
}
int main() {
    printf("Enter the string: ");
    if(yyparse()==0)
        printf("Valid string\n");
    else
        printf("Invalid string\n");
    return 0;
}
