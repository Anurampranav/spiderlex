/* Program 5: Lex program to check for the validity of expression */
%{
#include<stdio.h>
int valid=1,brackets=0,expectoperand=1;
%}
%%
[ \t]+ { ; }
[0-9]+|[a-zA-Z][a-zA-Z0-9]* { if(!expectoperand) valid=0;
                              expectoperand=0; }
[-+*/] { if(expectoperand) valid=0;
         expectoperand=1; }
"(" { if(!expectoperand) valid=0;
      brackets++;
      expectoperand=1; }
")" { if(expectoperand || brackets==0) valid=0;
      else brackets--;
      expectoperand=0; }
\n { if(expectoperand || brackets!=0) valid=0;
     if(valid)
         printf("Valid expression\n");
     else
         printf("Invalid expression\n");
     valid=1; brackets=0; expectoperand=1; }
. { valid=0; }
%%
int main()
{
    printf("Enter an expression:\n");
    yylex();
    return 0;
}
int yywrap()
{
    return 1;
}
