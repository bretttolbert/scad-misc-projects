OPENSCAD ?= openscad
PROJECTS := $(patsubst %/src/scad/main.scad,%,$(shell find projects -path '*/src/scad/main.scad' -type f | sort))
.DEFAULT_GOAL := all
.PHONY: all screenshots clean $(PROJECTS)

all: $(PROJECTS)

$(PROJECTS):
	$(MAKE) -C $@ OPENSCAD="$(OPENSCAD)"

screenshots:
	OPENSCAD="$(OPENSCAD)" bash dev/scripts/update_screenshots.sh

clean:
	@for project in $(PROJECTS); do $(MAKE) -C "$$project" clean || exit; done