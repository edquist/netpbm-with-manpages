SRCDIR = ../..
SCRSUBDIR = $(SRCDIR)/converter/ppm
BUILDDIR = ../..
include $(BUILDDIR)/Makefile.config

INCLUDE= -I$(SRCDIR)/util

SUBDIRS = hpcdtoppm ppmtompeg

PORTBINARIES =	411toppm eyuvtoppm gouldtoppm ilbmtoppm imgtoppm \
		leaftoppm mtvtoppm neotoppm \
		pcxtoppm pi1toppm picttoppm pjtoppm ppmtoacad \
		ppmtobmp ppmtoeyuv ppmtogif ppmtoleaf \
		ppmtoicr ppmtoilbm ppmtolj ppmtomitsu ppmtoneo \
		ppmtopcx ppmtopi1 ppmtopict ppmtopj \
		ppmtopjxl ppmtopuzz ppmtorgb3 ppmtosixel \
		ppmtotga ppmtowinicon ppmtoxpm ppmtoyuv ppmtoyuvsplit \
		qrttoppm rawtoppm rgb3toppm sldtoppm spctoppm \
		sputoppm tgatoppm winicontoppm ximtoppm xpmtoppm xvminitoppm \
		yuvtoppm yuvsplittoppm

# We don't build vidtoppm by default, because it requires special libraries
# and there is no known requirement for vidtoppm.


MERGEBINARIES = $(PORTBINARIES)
NOMERGEBINARIES =

BINARIES = $(MERGEBINARIES) $(NOMERGEBINARIES) 

OBJECTS = $(BINARIES:%=%.o)

MERGE_OBJECTS = $(BINARIES:%=%.o2)

.PHONY: all
all: $(BINARIES) $(SUBDIRS:%=%/all)

HEADERLINKS = pm_config.h pm.h pbm.h pgm.h ppm.h bmp.h shhopt.h ppmcmap.h \
	pbmfont.h bitio.h ppmfloyd.h ppmdraw.h

include $(SRCDIR)/Makefile.common
