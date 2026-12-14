/* Program 7: Lex program to copy the content of one file to another file */
%{
#include<stdio.h>
%}
%%
.|\n { ECHO; }
%%
int main()
{
    yyin=fopen("input.txt","r");
    yyout=fopen("output.txt","w");
    if(yyin==NULL || yyout==NULL)
    {
        printf("File opening error\n");
        return 1;
    }
    yylex();
    fclose(yyin);
    fclose(yyout);
    printf("File copied successfully\n");
    return 0;
}
int yywrap()
{
    return 1;
}
