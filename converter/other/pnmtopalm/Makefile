ifeq ($(SRCDIR)x,x)
  SRCDIR = $(CURDIR)/../../..
  BUILDDIR = $(SRCDIR)
endif
SUBDIR = converter/other/pnmtopalm
VPATH=.:$(SRCDIR)/$(SUBDIR)

include $(BUILDDIR)/Makefile.config

BINARIES = palmtopnm pnmtopalm
OBJECTS = $(BINARIES:%=%.o) palmcolormap.o
MERGE_OBJECTS = $(BINARIES:%=%.o2) palmcolormap.o
MERGEBINARIES = $(BINARIES)

all: $(BINARIES)

HEADERLINKS = pm_config.h pm.h pbm.h pgm.h ppm.h pnm.h shhopt.h

include $(SRCDIR)/Makefile.common

$(BINARIES): %: %.o palmcolormap.o $(NETPBMLIB) $(LIBOPT)
	$(LD) $(LDFLAGS) -o $@ $< palmcolormap.o `$(LIBOPT) $(NETPBMLIB)` \
	  $(CADD)

gen_palm_colormap : $(SUBDIR)/gen_palm_colormap.c palmcolormap.o
	$(CC) $(INCLUDE) $(CFLAGS) $(LDFLAGS) -o $@ $< palmcolormap.o \
	  `$(LIBOPT) $(NETPBMLIB)` $(CADD)


DATAFILE = palmcolor8.map palmgray1.map palmgray2.map palmgray4.map

# The following probably ought to be a separate install.data target, but
# today this is the only place in Netpbm that installs data files, and we're
# too lazy to add install.data to the whole package.  2001.01.07 BJH

install.bin: install.bin.local
.PHONY: install.bin.local
install.bin.local: $(PKGDIR)/misc $(DATAFILE:%=%_installdata)

install.merge: install.merge.local
.PHONY: install.merge.local
install.merge.local: $(PKGDIR)/misc $(DATAFILE:%=%_installdata)

%_installdata:
	$(INSTALL) -c -m $(INSTALL_PERM_DATA) \
	  $(SRCDIR)/$(SUBDIR)/$(@:%_installdata=%) $(PKGDIR)/misc;


clean: cleanspecial
.PHONY: cleanspecial
cleanspecial:
	rm -f gen_palm_colormap
