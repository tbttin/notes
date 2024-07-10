PARSER    := /usr/bin/pandoc
PFLAGS    := \
             --columns=72 \
	     --pdf-engine=pdfroff \
             # --variable=colorlinks
             # --highlight-style=tango
             # --number-sections
             # --from=commonmark
             # --toc
             # --to=ms
MAKEFLAGS += \
             --no-builtin-rules \
             --no-builtin-variables \
             --warn-undefined-variables

markdowns   := $(wildcard *.md */*.md)
pdf_targets := $(markdowns:%.md=%.pdf)
mkdir       := /usr/bin/mkdir --parents
rm          := /usr/bin/rm --force --recursive --verbose

all: $(pdf_targets)

%.pdf: %.md
	$(PARSER) $(PFLAGS) --output $@ -- $<

clean: clean-pdf

clean-pdf:
	@$(rm) -- $(pdf_targets)

.PHONY: all clean-pdf clean

