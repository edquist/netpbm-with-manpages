ifeq ($(SRCDIR)x,x)
  SRCDIR = $(CURDIR)/../../..
  BUILDDIR = $(SRCDIR)
endif
SUBDIR = converter/ppm/hpcdtoppm
VPATH=.:$(SRCDIR)/$(SUBDIR)

include $(BUILDDIR)/Makefile.config

all: hpcdtoppm

NONMAINOBJ = output.o color.o format.o tools.o error.o \
	ppm.o postscr.o const.o

OBJECTS = hpcdtoppm.o $(NONMAINOBJ)
MERGE_OBJECTS = hpcdtoppm.o2 $(NONMAINOBJ)

hpcdtoppm: $(OBJECTS) $(NETPBMLIB) $(LIBOPT)
	$(LD) $(LDFLAGS) -o hpcdtoppm $(OBJECTS) \
	  `$(LIBOPT) $(NETPBMLIB)` $(LDLIBS) \
	  $(RPATH) $(LADD)

HEADERLINKS = pm_config.h pm.h pbm.h pgm.h ppm.h ppmcmap.h

BINARIES = hpcdtoppm
MERGEBINARIES = $(BINARIES)
SCRIPTS = pcdovtoppm

include $(SRCDIR)/Makefile.common

install: install.bin.local
.PHONY: install.bin.local
install.bin.local: $(PKGDIR)/bin
# In June 2002, pcdovtoppm replaced pcdindex
	cd $(PKGDIR)/bin ; \
	$(SYMLINK) pcdindex$(EXE) pcdovtoppm


FORCE:
