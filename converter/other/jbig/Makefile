ifeq ($(SRCDIR)x,x)
  SRCDIR = $(CURDIR)/../../..
  BUILDDIR = $(SRCDIR)
endif
SUBDIR = converter/other/jbig
VPATH=.:$(SRCDIR)/$(SUBDIR)

include $(BUILDDIR)/Makefile.config

LIBJBIG_OBJECTS = jbig.o jbig_tab.o

INCLUDE =
ifneq ($(JBIGHDR_DIR),NONE)
  INCLUDE += -I$(JBIGHDR_DIR)
endif

ifneq ($(JBIGHDR_DIR),NONE)
  ifneq ($(JBIGLIB),NONE)
    BINARIES = jbigtopnm pnmtojbig
  endif
endif

OBJECTS = $(BINARIES:%=%.o) $(LIBJBIG_OBJECTS)

all: $(BINARIES)

HEADERLINKS = pm_config.h pm.h pbm.h pgm.h ppm.h pnm.h

include $(SRCDIR)/Makefile.common

$(BINARIES): %: %.o $(JBIGLIB_DEP) $(NETPBMLIB) $(LIBOPT) $(JBIGLIB)
	$(LD) $(LDFLAGS) -o $@ $< \
	 `$(LIBOPT) $(NETPBMLIB) $(JBIGLIB)` \
	  $(RPATH) $(LADD)


$(BUILDDIR)/converter/other/jbig/libjbig.a: $(LIBJBIG_OBJECTS)
	$(AR) -rc $@ $^
	$(RANLIB) $@

