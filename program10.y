/* Program 10: Yacc program to check for a valid expression */
%{
#include<stdio.h>
#include<ctype.h>
int yylex();
int yyerror(char *s);
%}
%token ID NUMBER
%left '+' '-'
%left '*' '/'
%%
s : E { printf("Valid expression\n"); }
  ;
E : E '+' E
  | E '-' E
  | E '*' E
  | E '/' E
  | '(' E ')'
  | ID
  | NUMBER
  ;
%%
int yylex() {
    int c;
    while((c=getchar())==' ' || c=='\t');
    if(isdigit(c))
    {
        while(isdigit(c=getchar()));
        ungetc(c,stdin);
        return NUMBER;
    }
    if(isalpha(c))
    {
        while(isalnum(c=getchar()));
        ungetc(c,stdin);
        return ID;
    }
    if(c=='\n' || c==EOF)
        return 0;
    return c;
}
int yyerror(char *s) {
    printf("Invalid expression\n");
    return 0;
}
int main() {
    printf("Enter an expression: ");
    yyparse();
    return 0;
}
