%{
#include <stdio.h>
#include <string.h>
#include <stdlib.h>

int yylex(void);
void yyerror(const char *s);

/* A small in-memory symbol table. */
char names[100][100];
int values[100];
int count = 0;

static void set_value(const char *name, int value) {
    int i;

    for (i = 0; i < count; i++) {
        if (strcmp(names[i], name) == 0) {
            values[i] = value;
            return;
        }
    }

    if (count < 100) {
        strncpy(names[count], name, sizeof(names[count]) - 1);
        names[count][sizeof(names[count]) - 1] = '\0';
        values[count] = value;
        count++;
    } else {
        fprintf(stderr, "Symbol table is full!\\n");
    }
}

static int get_value(const char *name) {
    int i;

    for (i = 0; i < count; i++) {
        if (strcmp(names[i], name) == 0) {
            return values[i];
        }
    }

    fprintf(stderr, "Undefined variable: %s\\n", name);
    return 0;
}
%}

%union {
    int num;
    char *str;
}

%token SET SHOW INVALID
%token <num> NUMBER
%token <str> ID STRING
%type <num> expression

%left '+' '-'
%left '*' '/'
%left UMINUS

%start program

%%

program:
      /* empty */
    | program statement
    ;

statement:
      SET ID '=' expression ';'
        {
            set_value($2, $4);
            printf("%s = %d\\n", $2, $4);
            free($2);
        }
    | SHOW expression ';'
        {
            printf("Result = %d\\n", $2);
        }
    | SHOW STRING ';'
        {
            printf("%s\\n", $2);
            free($2);
        }
    | error ';'
        {
            fprintf(stderr, "Invalid statement!\\n");
            yyerrok;
        }
    ;

expression:
      NUMBER
        { $$ = $1; }
    | ID
        {
            $$ = get_value($1);
            free($1);
        }
    | expression '+' expression
        { $$ = $1 + $3; }
    | expression '-' expression
        { $$ = $1 - $3; }
    | expression '*' expression
        { $$ = $1 * $3; }
    | expression '/' expression
        {
            if ($3 == 0) {
                yyerror("Division by zero");
                $$ = 0;
            } else {
                $$ = $1 / $3;
            }
        }
    | '-' expression %prec UMINUS
        { $$ = -$2; }
    | '(' expression ')'
        { $$ = $2; }
    ;

%%

void yyerror(const char *s) {
    fprintf(stderr, "Error: %s\\n", s);
}

int main(void) {
    printf("===== TextCalc Compiler =====\\n");
    yyparse();
    return 0;
}
