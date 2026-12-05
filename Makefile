TYPST ?= typst
MAIN := hphp-report.typ
PDF := hphp-report.pdf

.PHONY: report pdf team-card

report: pdf

pdf:
	$(TYPST) compile $(MAIN) $(PDF)

team-card:
	$(TYPST) compile phase-a/team-card.typ team-card.pdf
