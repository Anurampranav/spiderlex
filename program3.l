/* Program 3: Lex program to count number of characters, words, spaces, and lines in the given file */
%{
#include<stdio.h>
int ch=0,w=0,s=0,l=0;
%}
%%
\n { l++; ch++; }
" " { s++; ch++; }
[^ \t\n]+ { w++; ch+=yyleng; }
. { ch++; }
%%
int main()
{
    yyin=fopen("input.txt","r");
    if(yyin==NULL)
    {
        printf("Cannot open input file\n");
        return 1;
    }
    yylex();
    fclose(yyin);
    printf("Characters=%d\nWords=%d\n",ch,w);
    printf("Spaces=%d\nLines=%d\n",s,l);
    return 0;
}
int yywrap()
{
    return 1;
}
