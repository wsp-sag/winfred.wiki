
MASTER = winfred_usersguide.pdf

HOMEDIR = .
MDFILES := $(wildcard $(HOMEDIR)/*.md)
TEXFILES := $(MDFILES:$(HOMEDIR)/%.md=$(HOMEDIR)/%.tex)

all: $(MASTER)
	@ make clean

$(MASTER): winfred_usersguide.tex $(TEXFILES)
	@echo Building $@
	@pdflatex $< >/dev/null
	@pdflatex $< >/dev/null
	@pdflatex $< >/dev/null
	@pdflatex $< >/dev/null
	@pdflatex $< >/dev/null

$(TEXFILES): $(HOMEDIR)/%.tex: $(HOMEDIR)/%.md
	@echo knit $@ from $<
	pandoc -f markdown -t latex $< | cat > $@

clean:
	@ rm -f *.aux *.lof *.log *.lot *.toc Rplots.pdf
	@ rm -f *.bbl *.blg *.dvi
