SRCDIR = ../../..
SRCSUBDIR = $(SRCDIR)/converter/other/fiasco
BUILDDIR = $(SRCDIR)

include $(BUILDDIR)/Makefile.config

INCLUDE = -I$(SRCDIR)/util -I. -Icodec -Iinput -Ioutput -Ilib

BINARIES = pnmtofiasco fiascotopnm

MERGEBINARIES = $(BINARIES)

all: $(BINARIES)

FIASCOLIBS = codec/libfiasco_codec.a input/libfiasco_input.a \
	    output/libfiasco_output.a lib/libfiasco_lib.a 

COMMON_OBJECTS = binerror.o getopt.o getopt1.o params.o

OBJECTS = $(BINARIES:%=%.o) $(COMMON_OBJECTS)

MERGE_OBJECTS = $(BINARIES:%=%.o2) $(COMMON_OBJECTS)  $(FIASCOLIBS)

HEADERLINKS = pm_config.h pm.h pbm.h pgm.h ppm.h pnm.h

SUBDIRS = codec input output lib

include $(SRCDIR)/Makefile.common

$(BINARIES):%:%.o $(COMMON_OBJECTS) $(FIASCOLIBS) $(NETPBMLIB) \
   $(LIBOPT)
	$(LD) $(LDFLAGS) -o $@ $< $(COMMON_OBJECTS) \
	`$(LIBOPT) $(FIASCOLIBS) $(NETPBMLIB)` -lm $(CADD)

codec/libfiasco_codec.a: FORCE
	$(MAKE) -C codec libfiasco_codec.a

input/libfiasco_input.a: FORCE
	$(MAKE) -C input libfiasco_input.a

output/libfiasco_output.a: FORCE
	$(MAKE) -C output libfiasco_output.a

lib/libfiasco_lib.a: FORCE
	$(MAKE) -C lib libfiasco_lib.a

