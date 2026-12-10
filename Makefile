.PHONY: all clean tbd

# supplementary first: main.tex reads supplementary.aux (xr package) for its S-figure numbers
all:
	cd manuscript && latexmk -pdf -interaction=nonstopmode -halt-on-error supplementary.tex
	cd manuscript && latexmk -pdf -interaction=nonstopmode -halt-on-error main.tex

clean:
	cd manuscript && latexmk -C supplementary.tex && latexmk -C main.tex

tbd:
	grep -rn "TBD" manuscript/sections manuscript/main.tex manuscript/supplementary.tex
