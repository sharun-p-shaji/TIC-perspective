.PHONY: all clean tbd

all:
	cd manuscript && latexmk -pdf -interaction=nonstopmode -halt-on-error main.tex

clean:
	cd manuscript && latexmk -C main.tex && rm -f main.bbl

tbd:
	grep -rn "TBD" manuscript/sections manuscript/main.tex
