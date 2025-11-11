RM=rm -f
LaTeX=pdflatex

App=qnm_exc
Figures= \
	exc_fac_l2.pdf heff_l2_n0.pdf qnm_spectrum_eft_wide.pdf \
	reggewheeler_potential.pdf rel_change_l2n0.pdf rel_change_l2.pdf \
	spectrum_soft_uv_edited.pdf vals_epsilon_f_even_odd.pdf zerilli_potential.pdf

all: ${App}.pdf

## A way to hack in 2-pass LaTex processing that correctly addresses its root need.
${App}.aux: ${App}.tex
	@${LaTeX} ${App}.tex
${App}.pdf: ${App}.aux
	@${LaTeX} ${App}.tex

## Dependencies.
${App}.tex: int_cont.tex qnm_exc.bbl $(Figures:%=figs/%)

clean:
	@${RM} ${Pdfs}
	@${RM} ${App}Notes.bib
	@${RM} ${App}.out
logclean: clean
	@${RM} ${App}.log
	@${RM} ${App}.aux
clobber: logclean
	@${RM} ${App}.pdf
