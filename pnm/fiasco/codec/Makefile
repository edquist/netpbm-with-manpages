SRCDIR=../../..

include $(SRCDIR)/Makefile.config

PNMDIR = $(SRCDIR)/pnm
PPMDIR = $(SRCDIR)/ppm
PGMDIR = $(SRCDIR)/pgm
PBMDIR = $(SRCDIR)/pbm

INCLUDE = -I$(SRCDIR) -I$(PNMDIR) -I$(PPMDIR) -I$(PGMDIR) -I$(PBMDIR) \
          -I$(SRCDIR)/shhopt -I. -I.. -I../lib -I../input -I../output

OBJECTS =  approx.o bintree.o coder.o coeff.o \
           control.o decoder.o dfiasco.o domain-pool.o ip.o motion.o mwfa.o \
           options.o prediction.o subdivide.o tiling.o wfalib.o

all: libfiasco_codec.a

libfiasco_codec.a: $(OBJECTS)
	ar -rc $@ $(OBJECTS)

.PHONY: clean
clean: clean.common

include $(SRCDIR)/Makefile.common
