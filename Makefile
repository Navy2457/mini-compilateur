.RECIPEPREFIX = >

compilateur: src/lexer.l src/parser.y src/symbol_table.c src/symbol_table.h
> cd src && bison -d parser.y
> cd src && flex lexer.l
> gcc src/parser.tab.c src/lex.yy.c src/symbol_table.c -o compilateur

clean:
> rm -f compilateur src/parser.tab.c src/parser.tab.h src/lex.yy.c src/lexer