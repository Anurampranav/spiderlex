/* Program 6: Lex program to check whether the given sentence is simple or complex */
%{
#include<stdio.h>
int conjunction=0;
%}
%%
[aA]nd|or|but|because|although |
though|when|while|if|since |
unless|before|after|until { conjunction=1; }
[a-zA-Z]+ { ; }
\n { if(conjunction)
         printf("Complex sentence\n");
     else
         printf("Simple sentence\n");
     conjunction=0; }
. { ; }
%%
int main()
{
    printf("Enter a sentence:\n");
    yylex();
    return 0;
}
int yywrap()
{
    return 1;
}
