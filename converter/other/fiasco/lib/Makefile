SRCDIR = ../../../..
BUILDDIR = $(SRCDIR)

include $(BUILDDIR)/Makefile.config

OBJECTS = arith.o bit-io.o dither.o error.o image.o list.o misc.o rpf.o

INCLUDE = -I$(SRCDIR)/util -I..

all: libfiasco_lib.a

HEADERLINKS = pm_config.h pm.h pbm.h pgm.h ppm.h pnm.h

include $(SRCDIR)/Makefile.common

libfiasco_lib.a: $(OBJECTS)
	$(AR) -rc $@ $(OBJECTS)
	$(RANLIB) $@

