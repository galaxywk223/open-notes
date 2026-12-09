# Open Notes cross-platform build Makefile (Linux / macOS / WSL)
# Usage:
#   make                                   # Build all courses into build/
#   make COURSE=math/linear-algebra        # Build a single course
#   make FONTSET=fandol                    # Override ctex fontset
#   make publish                           # Build and update published PDFs
#   make clean                             # Remove build artifacts

SHELL := /usr/bin/env bash
XELATEX ?= xelatex
PYTHON ?= python3
COURSE ?=
FONTSET ?=

.PHONY: all publish clean list

all:
	@$(MAKE) --no-print-directory _run PUBLISH=0

publish:
	@$(MAKE) --no-print-directory _run PUBLISH=1

list:
	@$(PYTHON) -c "import json; d=json.load(open('courses.json', encoding='utf-8')); print('\n'.join(f'{k} -> {v}' for k,v in sorted(d.items())))"

_run:
	@set -euo pipefail; \
	ROOT="$$(pwd)"; \
	SCRATCH="$$ROOT/build/.tmp-$$$$"; \
	trap 'rm -rf "$$SCRATCH"' EXIT; \
	if [[ -n "$(FONTSET)" ]]; then \
		TEX_INPUT='\def\notesfontset{$(FONTSET)}\input{main.tex}'; \
	else \
		TEX_INPUT='main.tex'; \
	fi; \
	while IFS=$$'\t' read -r cid pdf; do \
		[[ -z "$$cid" ]] && continue; \
		if [[ -n "$(COURSE)" && "$$cid" != "$(COURSE)" ]]; then continue; fi; \
		SRC="$$ROOT/$$cid/src"; \
		OUT="$$SCRATCH/$$cid"; \
		mkdir -p "$$OUT"; \
		for pass in 1 2; do \
			echo "Compiling $$cid ($$pass/2)"; \
			(cd "$$SRC" && "$(XELATEX)" -interaction=nonstopmode -halt-on-error -file-line-error -jobname=main -output-directory="$$OUT" "$$TEX_INPUT" > "$$OUT/pass-$$pass.out"); \
		done; \
		mkdir -p "$$ROOT/build/$$cid"; \
		cp "$$OUT/main.pdf" "$$ROOT/build/$$cid/$$pdf"; \
		echo "Preview: build/$$cid/$$pdf"; \
		if [[ "$(PUBLISH)" == "1" ]]; then \
			cp "$$OUT/main.pdf" "$$ROOT/$$cid/$$pdf"; \
			echo "Published: $$cid/$$pdf"; \
		fi; \
	done < <($(PYTHON) -c "import json; d=json.load(open('courses.json', encoding='utf-8')); [print(f'{k}\t{v}') for k,v in sorted(d.items())]")

clean:
	@rm -rf build
	@find math -type f \( -name '*.aux' -o -name '*.log' -o -name '*.out' -o -name '*.toc' -o -name '*.fls' -o -name '*.fdb_latexmk' -o -name '*.synctex.gz' -o -name '*.xdv' \) -delete
