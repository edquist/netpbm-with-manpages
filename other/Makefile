ifeq ($(SRCDIR)x,x)
  SRCDIR = $(CURDIR)/..
  BUILDDIR = $(SRCDIR)
endif
SUBDIR = other
VPATH=.:$(SRCDIR)/$(SUBDIR)

include $(BUILDDIR)/Makefile.config

ifneq ($(LINUXSVGALIB),NONE)
  INCLUDE += -I$(LINUXSVGAHDR_DIR)
endif

# We tend to separate out the build targets so that we don't have
# any more dependencies for a given target than it really needs.
# That way, if there is a problem with a dependency, we can still
# successfully build all the stuff that doesn't depend upon it.
# This package is so big, it's useful even when some parts won't 
# build.

PORTBINARIES = pamchannel pamendian  pamstack \
	       pnmarith pnmdepth pnmsplit

MATHBINARIES = pnmcolormap 

# We don't include programs that have special library dependencies in the
# merge scheme, because we don't want those dependencies to prevent us
# from building all the other programs.

BINARIES = $(PORTBINARIES) $(MATHBINARIES)

ifneq ($(LINUXSVGALIB),NONE)
  BINARIES += ppmsvgalib
endif

SCRIPTS = ppmtomap

OBJECTS = $(BINARIES:%=%.o)

MERGE_OBJECTS = $(BINARIES:%=%.o2)

.PHONY: all
all: $(BINARIES)

HEADERLINKS = pm_config.h pm.h pbm.h pgm.h ppm.h pnm.h pam.h pammap.h \
	colorname.h shhopt.h

include $(SRCDIR)/Makefile.common

ppmsvgalib: %: %.o $(NETPBMLIB) $(LIBOPT)
	$(LD) $(LDFLAGS) -o $@ $< `$(LIBOPT) $(NETPBMLIB)` $(LINUXSVGALIB) \
	   -lm $(CADD) 

FORCE:
