SRCDIR = ../../..
SRCSUBDIR = $(SRCDIR)/converter/pbm/pbmtoppa
BUILDDIR = ../../..

include $(BUILDDIR)/Makefile.config

INCLUDE = -I$(SRCDIR)/util

all: pbmtoppa

BINARIES = pbmtoppa

MERGEBINARIES = $(BINARIES)

OBJECTS = pbmtoppa.o ppa.o pbm.o cutswath.o
MERGE_OBJECTS = pbmtoppa.o2 ppa.o pbm.o cutswath.o

HEADERLINKS = pm_config.h pm.h pbm.h

include $(SRCDIR)/Makefile.common

pbmtoppa: $(OBJECTS) $(NETPBMLIB) $(LIBOPT)
	$(LD) $(LDFLAGS) -o pbmtoppa $(OBJECTS) `$(LIBOPT) $(NETPBMLIB)`

