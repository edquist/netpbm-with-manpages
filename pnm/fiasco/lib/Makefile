SRCDIR = ../../..

include $(SRCDIR)/Makefile.config

OBJECTS = arith.o bit-io.o dither.o error.o image.o list.o misc.o rpf.o
PNMDIR = $(SRCDIR)/pnm
PPMDIR = $(SRCDIR)/ppm
PGMDIR = $(SRCDIR)/pgm
PBMDIR = $(SRCDIR)/pbm

INCLUDE = -I$(SRCDIR) -I$(PNMDIR) -I$(PPMDIR) -I$(PGMDIR) -I$(PBMDIR) \
          -I$(SRCDIR)/shhopt -I..

all: libfiasco_lib.a

libfiasco_lib.a: $(OBJECTS)
	ar -rc $@ $(OBJECTS)

.PHONY: clean
clean: clean.common

include $(SRCDIR)/Makefile.common
