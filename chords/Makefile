##==============================================================================
## [Filename]       lilypond.mk
## [Project]        -
## [Author]         Ciro Bermudez - cirofabian.bermudez@gmail.com
## [Language]       GNU Makefile
## [Created]        -
## [Modified]       -
## [Description]    LaTeX Makefile compilation
## [Notes]          -
## [Status]         stable
## [Revisions]      -
##==============================================================================


# ================================= VARIABLES ==================================

CUR_DATE := $(shell date +%Y-%m-%d_%H-%M-%S)

# ------------------------------ TERMINAL COLORS -------------------------------
C_RED := \033[31m
C_GRN := \033[32m
C_BLU := \033[34m
C_YEL := \033[33m
C_CYN := \033[36m
C_RST := \033[0m

TARGET = chords

# ================================  TARGETS  ==================================
.DEFAULT_GOAL := all
SHELL         := bash

.PHONY: all
all: help
#_______________________________________________________________________________

.PHONY: compile
compile: ## LilyPond: Compiles the LilyPond file
	lilypond $(TARGET).ly
#_______________________________________________________________________________

.PHONY: midi
midi: ## LilyPond: Generates MIDI file
	timidity $(TARGET).midi
#_______________________________________________________________________________

.PHONY: clean
clean: ## LilyPond: Cleans up generated files
	rm -f $(TARGET).pdf $(TARGET).midi $(TARGET).ogg
#_______________________________________________________________________________

.PHONY: help
help: ## LilyPond: Displays help message
	@printf "%s\n" "================================================================================"
	@printf "%s\n" "                                    LILYPOND.MK                                    "
	@printf "%s\n" "================================================================================"
	@printf "%s\n" "Usage: make <target> [variables]"
	@printf "%s\n" "------------------------------------ TARGETS -----------------------------------"
	@grep -h -E '[a-zA-Z0-9_-]+:.*?## .*$$' $(MAKEFILE_LIST) | \
	awk 'BEGIN {FS = ":.*?## "}; {printf "- make $(C_CYN)%-15s$(C_RST) %s\n", $$1, $$2}'
	@printf "%s\n" "================================================================================"
#_______________________________________________________________________________
