/* Program 13: Yacc program to evaluate a valid mathematical expression */
%{
#include<stdio.h>
int yylex();
int yyerror(char *s);
%}
%token NUM
%left '+' '-'
%left '*' '/'
%%
S : E { printf("Valid expression\nValue = %d\n",$1); }
  ;
E : E '+' E { $$ = $1 + $3; }
  | E '-' E { $$ = $1 - $3; }
  | E '*' E { $$ = $1 * $3; }
  | E '/' E { if($3==0)
              {
                  printf("Division by zero\n");
                  YYABORT;
              }
              $$ = $1 / $3; }
  | '(' E ')' { $$ = $2; }
  | NUM { $$ = $1; }
  ;
%%
int yylex()
{
    int c;
    while((c=getchar())==' ' || c=='\t');
    if(c>='0' && c<='9')
    {
        ungetc(c,stdin);
        scanf("%d",&yylval);
        return NUM;
    }
    if(c=='\n' || c==EOF)
        return 0;
    return c;
}
int yyerror(char *s)
{
    printf("Invalid expression\n");
    return 0;
}
int main()
{
    printf("Enter expression: ");
    yyparse();
    return 0;
}
