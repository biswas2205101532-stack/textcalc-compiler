%{
#include "parser.tab.h"
#include <stdlib.h>
#include <string.h>

static char *copy_text(const char *text, size_t length) {
    char *copy = (char *)malloc(length + 1);
    if (!copy) return NULL;
    memcpy(copy, text, length);
    copy[length] = '\0';
    return copy;
}
%}

%option noyywrap

%%

"set"           { return SET; }
"show"          { return SHOW; }

[0-9]+          {
                    yylval.num = atoi(yytext);
                    return NUMBER;
                }

[a-zA-Z_][a-zA-Z0-9_]* {
                    yylval.str = copy_text(yytext, (size_t)yyleng);
                    if (!yylval.str) return INVALID;
                    return ID;
                }

\"[^\"\n]*\"    {
                    /* Remove the opening and closing quotation marks safely. */
                    yylval.str = copy_text(yytext + 1, (size_t)yyleng - 2);
                    if (!yylval.str) return INVALID;
                    return STRING;
                }

"+"             { return '+'; }
"-"             { return '-'; }
"*"             { return '*'; }
"/"             { return '/'; }
"="             { return '='; }
"("             { return '('; }
")"             { return ')'; }
";"             { return ';'; }

[ \t\r\n]+      { /* Ignore whitespace. */ }

.               { return INVALID; }

%%
