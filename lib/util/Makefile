ifeq ($(SRCDIR)x,x)
  SRCDIR = $(CURDIR)/../..
  BUILDDIR = $(SRCDIR)
endif
SUBDIR = lib/util
VPATH=.:$(SRCDIR)/$(SUBDIR)

include $(BUILDDIR)/Makefile.config

CCOPT = $(CFLAGS) $(CFLAGS_SHLIB) $(CFLAGS_PERSONAL) $(CADD)
INCLUDES = -I $(BUILDDIR)

# nstring is required for asprintf(), etc.  Also some systems don't have
# snprintf(), e.g. Solaris 2.5.1.  2002.03.29.
UTILOBJECTS = shhopt.o nstring.o

MERGE_OBJECTS =

all: $(UTILOBJECTS)

HEADERLINKS = pm_config.h

include $(SRCDIR)/Makefile.common

$(UTILOBJECTS):%.o:%.c
	$(CC) -c $(INCLUDES) $(CCOPT) -o $@ $<

testnstring: test.c nstring.h nstring.o
	$(CC) $(CFLAGS) $(CADD) -o $@ nstring.o $<

include Makefile.depend
