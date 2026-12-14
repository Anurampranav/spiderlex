/* Program 4: Lex program to separate comment lines in the given program */
%{
#include<stdio.h>
%}
%%
"//".* { printf("Single Line Comment:\n");
         printf("%s\n",yytext); }
"/*"([^*]|\*+[^*/])*\*+"/" { printf("Multi Line Comment:\n");
                             printf("%s\n",yytext); }
.|\n { ; }
%%
int main()
{
    yyin=fopen("input.c","r");
    if(yyin==NULL)
    {
        printf("Cannot open input file\n");
        return 1;
    }
    yylex();
    fclose(yyin);
    return 0;
}
int yywrap()
{
    return 1;
}
