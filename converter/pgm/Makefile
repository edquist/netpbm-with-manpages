SRCDIR = ../..
SRCSUBDIR = $(SRCDIR)/converter/pgm
BUILDDIR = ../..
include $(BUILDDIR)/Makefile.config

INCLUDE = -I$(SRCDIR)/util

PORTBINARIES =	asciitopgm bioradtopgm fstopgm hipstopgm \
		lispmtopgm pgmtofs pgmtolispm psidtopgm spottopgm sbigtopgm
MATHBINARIES =	rawtopgm
BINARIES =	$(PORTBINARIES) $(MATHBINARIES)

OBJECTS = $(BINARIES:%=%.o)
MERGEBINARIES = $(BINARIES)
MERGE_OBJECTS = $(MERGEBINARIES:%=%.o2)

.PHONY: all
all: $(BINARIES)

HEADERLINKS = pm_config.h pm.h pbm.h pgm.h shhopt.h nstring.h

include $(SRCDIR)/Makefile.common
