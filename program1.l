/* Program 1: Lex program to count number of vowels and consonants in the given input */
%{
#include<stdio.h>
int v=0,c=0;
%}
%%
[aeiouAEIOU] { v++; }
[a-zA-Z] { c++; }
.|\n { ; }
%%
int main()
{
    printf("Enter input:\n");
    yylex();
    printf("Vowels=%d\nConsonants=%d\n",v,c);
    return 0;
}
int yywrap()
{
    return 1;
}
