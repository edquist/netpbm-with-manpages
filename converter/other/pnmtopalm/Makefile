SRCDIR = ../../..
BUILDDIR = $(SRCDIR)
SRCSUBDIR = $(SRCDIR)/converter/other/pnmtopalm

include $(BUILDDIR)/Makefile.config

INCLUDE = -I$(SRCDIR)/util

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

gen_palm_colormap : $(SRCSUBDIR)/gen_palm_colormap.c palmcolormap.o
	$(CC) $(INCLUDE) $(CFLAGS) $(LDFLAGS) -o $@ $< palmcolormap.o \
	  `$(LIBOPT) $(NETPBMLIB)` $(CADD)


DATAFILE = palmcolor8.map palmgray1.map palmgray2.map palmgray4.map

# The following probably ought to be a separate install.data target, but
# today this is the only place in Netpbm that installs data files, and we're
# too lazy to add install.data to the whole package.  2001.01.07 BJH

install.bin: install.bin.local
.PHONY: install.bin.local
install.bin.local: $(PKGDIR)/misc $(DATAFILE:%=%_installdata)

%_installdata:
	$(INSTALL) -c -m $(INSTALL_PERM_DATA) \
	  $(SRCSUBDIR)/$(@:%_installdata=%) $(PKGDIR)/misc;


clean: cleanspecial
.PHONY: cleanspecial
cleanspecial:
	rm -f gen_palm_colormap
