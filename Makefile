LATEXMK ?= latexmk
FLAGS = -pdf -interaction=nonstopmode -halt-on-error -file-line-error -latexoption=-no-shell-escape
.PHONY: all book chapter check

all: book chapter

book:
	cd src && $(LATEXMK) $(FLAGS) main.tex

chapter:
	cd src && $(LATEXMK) $(FLAGS) complexity-standalone.tex

check: all
	@set -e; for name in main complexity-standalone; do \
		test -s src/$$name.pdf; \
		grep -Fq 'chapters/04-complexity.tex' src/$$name.fls; \
		for label in chap:complexity thm:ch4-thickness thm:ch4-fermi thm:ch4-gaps thm:ch4-one; do \
			grep -Fq "\\newlabel{$$label}" src/$$name.aux || exit 1; \
		done; \
		if grep -E 'undefined (references|citations)|multiply defined|multiply-defined|Missing character:|Overfull .[hv]box|Warning: (Reference|Citation)' src/$$name.log; then exit 1; fi; \
	done
