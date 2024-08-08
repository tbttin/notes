PARSER    := /usr/bin/pandoc
PFLAGS    := \
             --columns=72 \
	     --pdf-engine=pdfroff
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

out_dir      := output
pdf_dir      := $(out_dir)/pdf
markdowns    := $(wildcard *.md */*.md)
pdfs         := $(addprefix $(pdf_dir)/, $(markdowns:%.md=%.pdf))
pdf_sub_dirs := $(sort $(dir $(pdfs)))
mkdir        := /usr/bin/mkdir --parents
rm           := /usr/bin/rm --force --recursive --verbose

all: $(pdfs)

.SECONDEXPANSION:
$(pdf_dir)/%.pdf: %.md | $$(@D)
	$(PARSER) $(PFLAGS) --output $@ -- $<

$(pdf_sub_dirs):
	@$(mkdir) -- $@

clean: clean-pdf

clean-pdf:
	@$(rm) -- $(pdfs)

.PHONY: all clean-pdf clean

