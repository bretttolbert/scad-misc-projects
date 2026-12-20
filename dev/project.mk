OPENSCAD ?= openscad
SOURCE := src/scad/main.scad
SCAD_FILES := $(wildcard src/scad/*.scad) $(wildcard src/resources/*) $(EXTRA_SCAD_FILES) $(REPO_ROOT)/dev/scad/render.scad

.DEFAULT_GOAL := all
.PHONY: all screenshots clean

ifneq ($(filter all out/%.stl,$(or $(MAKECMDGOALS),all)),)
PARTS := $(shell $(OPENSCAD) --export-format=echo -o - -D 'action="echovars"' -D 'echovars=["PARTS"]' $(SOURCE) | sed -n 's/^ECHO: PARTS = \[\(.*\)\]$$/\1/p' | tr -d '"' | tr ',' ' ')
ifeq ($(strip $(PARTS)),)
$(error Could not discover parts from OpenSCAD)
endif
endif

all: $(addprefix out/,$(addsuffix .stl,$(PARTS)))

out/%.stl: $(SCAD_FILES)
	@mkdir -p $(@D)
	$(OPENSCAD) -o $@ -D 'parts=["$*"]' $(SOURCE)

screenshots:
	OPENSCAD="$(OPENSCAD)" bash $(REPO_ROOT)/dev/scripts/update_screenshots.sh -p "$(CURDIR)"

clean:
	rm -rf out