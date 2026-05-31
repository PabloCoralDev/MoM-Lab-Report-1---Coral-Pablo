MAIN   = main
LATEX  = pdflatex
FLAGS  = -interaction=nonstopmode -halt-on-error

.PHONY: all clean watch

all: $(MAIN).pdf

$(MAIN).pdf: $(MAIN).tex sections/*.tex
	$(LATEX) $(FLAGS) $(MAIN)
	$(LATEX) $(FLAGS) $(MAIN)

clean:
	rm -f $(MAIN).pdf $(MAIN).aux $(MAIN).log $(MAIN).toc \
	       $(MAIN).out $(MAIN).fls $(MAIN).fdb_latexmk \
	       $(MAIN).synctex.gz

watch:
	latexmk -pvc -pdf -interaction=nonstopmode $(MAIN)
