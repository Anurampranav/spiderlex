/* Program 8: Lex program to count integer numbers and floating-point numbers in a given input */
%{
#include<stdio.h>
int integers=0,floats=0;
%}
%%
[0-9]+\.[0-9]+ { floats++; }
[0-9]+ { integers++; }
.|\n { ; }
%%
int main()
{
    printf("Enter the input:\n");
    yylex();
    printf("No. of Integer numbers: %d\n",integers);
    printf("No. of Floating-point numbers: %d\n",floats);
    return 0;
}
int yywrap()
{
    return 1;
}
