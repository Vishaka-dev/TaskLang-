all:
	win_bison -d parser.y
	win_flex lexer.l
	gcc lex.yy.c parser.tab.c -o tasklang.exe

run:
	tasklang.exe