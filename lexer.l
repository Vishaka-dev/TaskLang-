%option noyywrap

%{
#include "parser.tab.h"
#include <stdio.h>
%}

HELLO "hello"

%%
{HELLO} { return HELLO; }
[ \t\n]  ; /* Ignore whitespace */
.       { printf("Invalid token: %s\n", yytext); }
%%