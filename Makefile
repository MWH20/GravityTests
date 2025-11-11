RM=rm -f
LaTeX=pdflatex

App=PhysRevD
Figures= \
	0a6757c6-7d78-4692-bce2-2ff7e6e7c852.png \
	11ee14da-4670-484f-bb29-5c7f620567a1.png \
	1e8a2d56-9ec0-439f-b97d-2582b2386934.png \
	7381c08c-30d5-468d-98af-e7ad2847f118.png \
	755464bb-d462-4bbc-8a9a-b8c8a9d5d7bc.png \
	bf464467-228c-49ba-8f9e-4f65b343b1a0.png \
	c9dd75a5-b63a-4861-b9c9-7a5cd76a1b63.png \
	f42abb44-d87a-4e4f-91c5-e755747f6b41.png \
	f42e856a-22b7-4eb6-8a64-0b4a4d0d4c7c.png

all: ${App}.pdf

## A way to hack in 2-pass LaTeX processing that correctly addresses its root need.
${App}.aux: ${App}.tex
	@${LaTeX} ${App}.tex
${App}.pdf: ${App}.aux
	@${LaTeX} ${App}.tex

## Dependencies.
${App}.tex: math-utf8.sty $(Figures:%=Web/%)

clean:
	@${RM} ${App}.toc
	@${RM} ${App}Notes.bib
	@${RM} ${App}.out
logclean: clean
	@${RM} ${App}.log
	@${RM} ${App}.aux
clobber: logclean
	@${RM} ${App}.pdf
