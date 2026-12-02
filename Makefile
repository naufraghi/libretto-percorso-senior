.PHONY: build watch clean

build:
	typst compile main.typ percorso-senior.pdf

watch:
	typst watch main.typ percorso-senior.pdf

clean:
	rm -f percorso-senior.pdf
