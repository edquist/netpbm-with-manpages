ifeq ($(SRCDIR)x,x)
  SRCDIR = $(CURDIR)/../../..
  BUILDDIR = $(SRCDIR)
endif
SUBDIR = converter/other/cameratopam
VPATH=.:$(SRCDIR)/$(SUBDIR)

ifneq ($(JPEGLIB),NONE)
  ifneq ($(JPEGHDR_DIR)x,x)
    INCLUDES += -I$(JPEGHDR_DIR)
    CFLAGS += -DHAVE_JPEG
  endif
endif

include $(BUILDDIR)/Makefile.config


.PHONY: all
all: cameratopam

OBJECTS = util.o identify.o cameratopam.o camera.o foveon.o decode.o \
	canon.o ljpeg.o dng.o

MERGE_OBJECTS =

HEADERLINKS = pm_config.h pm_c_util.h pm.h \
  pam.h pnm.h ppm.h pgm.h pbm.h ppmcmap.h \
  mallocvar.h shhopt.h

BINARIES = cameratopam
MERGEBINARIES = 
SCRIPTS = 

cameratopam: $(OBJECTS) $(NETPBMLIB) $(LIBOPT)
	$(LD) -o $@ $(LDFLAGS) \
          $(OBJECTS) `$(LIBOPT) $(NETPBMLIB) $(LIBOPTR)` \
	  $(MATHLIB) $(LDLIBS) \
	  $(RPATH) $(LADD)

include $(SRCDIR)/Makefile.common
