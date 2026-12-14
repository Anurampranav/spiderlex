/* Program 2: Lex program to count number of + and - operators in the given input expression */
%{
#include<stdio.h>
int p=0,m=0;
%}
%%
"+" { p++; }
"-" { m++; }
.|\n { ; }
%%
int main()
{
    printf("Enter expression:\n");
    yylex();
    printf("No. of + operators: %d\n",p);
    printf("No. of - operators: %d\n",m);
    return 0;
}
int yywrap()
{
    return 1;
}
