ifeq ($(SRCDIR)x,x)
  SRCDIR = $(CURDIR)/../..
  BUILDDIR = $(SRCDIR)
endif
SUBDIR = converter/other
VPATH=.:$(SRCDIR)/$(SUBDIR)

include $(BUILDDIR)/Makefile.config

SUBDIRS = jbig pnmtopalm jpeg2000
ifneq ($(BUILD_FIASCO), N)
  SUBDIRS += fiasco
endif

INCLUDES = -I$(SRCDIR)/util 
ifneq ($(TIFFLIB),NONE)
  ifneq ($(TIFFHDR_DIR)x,x)
    INCLUDES += -I$(TIFFHDR_DIR)
  endif
endif
ifneq ($(PNGLIB),NONE)
  ifneq ($(PNGHDR_DIR)x,x)
    INCLUDES += -I$(PNGHDR_DIR)
  endif
  ifneq ($(ZHDR_DIR)x,x)
    INCLUDES += -I$(ZHDR_DIR)
  endif
endif
ifneq ($(JPEGLIB),NONE)
  ifneq ($(JPEGHDR_DIR)x,x)
    INCLUDES += -I$(JPEGHDR_DIR)
  endif
endif
ifneq ($(URTLIB),NONE)
  ifneq ($(URTHDR_DIR)x,x)
    INCLUDES += -I$(URTHDR_DIR)
  endif
endif

PORTBINARIES =  bmptopnm fitstopnm gemtopnm giftopnm hdifftopam infotopam \
		pamtodjvurle \
		pamtohdiff pamtohtmltbl pamtopfm pamtopnm pamtouil \
		pbmtopgm pfmtopam \
	        pgmtopbm pgmtoppm ppmtopgm pnmtoddif pnmtofits \
		pnmtopclxl pnmtopnm pnmtops \
		pnmtosgi pnmtosir pamtotga pnmtoxwd pstopnm \
		sgitopnm sirtopnm xwdtopnm zeisstopnm

BINARIES = $(PORTBINARIES) pnmtorast rasttopnm

ifneq ($(PNGLIB),NONE)
  ifneq ($(ZLIB),NONE)
    BINARIES += pnmtopng pngtopnm
  endif
endif
ifneq ($(JPEGLIB),NONE)
  BINARIES += jpegtopnm pnmtojpeg
endif
ifneq ($(TIFFLIB),NONE)
  BINARIES += tifftopnm pnmtotiff pnmtotiffcmyk
endif
ifneq ($(URTLIB),NONE)
  BINARIES +=  rletopnm pnmtorle
endif

MERGEBINARIES = $(BINARIES)

OBJECTS = $(BINARIES:%=%.o) exif.o rast.o pngtxt.o
MERGE_OBJECTS = $(MERGEBINARIES:%=%.o2) exif.o rast.o pngtxt.o
ifneq ($(JPEGLIB),NONE)
  OBJECTS += jpegdatasource.o
  MERGE_OBJECTS += jpegdatasource.o
endif


SCRIPTS = anytopnm pnmtoplainpnm

.PHONY: all
all:	$(BINARIES) $(SUBDIRS:%=%/all)

# The Tiff library references math functions.
# Some Tiff libraries need the Z compression library.  See the TIFFLIB_LDFLAGS
# variable in Makefile.config.
# Some Tiff libraries need the JPEG library.  Others either don't do JPEG
# compression or have the JPEG routines statically bound in.  We should fix
# the following so that it doesn't include a -ljpeg option when the jpeg 
# library isn't needed, because that can cause an unnecessary runtime
# dependency.
ifeq ($(JPEGLIB),NONE)
  TIFFJPEGLIB = 
else
  TIFFJPEGLIB = $(JPEGLIB)
endif

HEADERLINKS = pm_config.h pm.h pbm.h pgm.h ppm.h ppmcmap.h pnm.h pam.h \
	shhopt.h nstring.h bmp.h tga.h bitio.h ppmcmap.h pammap.h colorname.h \
	mallocvar.h pm_gamma.h

include $(SRCDIR)/Makefile.common

ifeq ($(NEED_RUNTIME_PATH),Y)
  LIBOPTR = -runtime
else
  LIBOPTR =
endif

tifftopnm pnmtotiff pnmtotiffcmyk: %: %.o $(NETPBMLIB) $(LIBOPT)
	$(LD) $(LDFLAGS) -o $@ $@.o \
	  `$(LIBOPT) $(NETPBMLIB) $(LIBOPTR) $(TIFFLIB) $(TIFFJPEGLIB)` \
	   $(MATHLIB) $(TIFFLIB_LDFLAGS) $(LDLIBS) $(RPATH) $(LADD)

pngtopnm: %: %.o $(NETPBMLIB) $(LIBOPT)
	$(LD) $(LDFLAGS) -o $@ $@.o \
	  `$(LIBOPT) $(NETPBMLIB) $(LIBOPTR) $(PNGLIB) $(ZLIB)` \
	  $(MATHLIB) $(LDLIBS) $(RPATH) $(LADD)

pnmtopng: %: %.o pngtxt.o $(NETPBMLIB) $(LIBOPT)
	$(LD) $(LDFLAGS) -o $@ $@.o pngtxt.o \
	  `$(LIBOPT) $(NETPBMLIB) $(LIBOPTR) $(PNGLIB) $(ZLIB)` \
	  $(MATHLIB) $(LDLIBS) $(RPATH) $(LADD)

jpegtopnm: %: %.o jpegdatasource.o exif.o $(NETPBMLIB) $(LIBOPT)
	$(LD) $(LDFLAGS) -o $@ $< jpegdatasource.o exif.o \
	  `$(LIBOPT) $(NETPBMLIB) $(LIBOPTR) $(JPEGLIB)` \
	  $(MATHLIB) $(LDLIBS) $(RPATH) $(LADD) 

pnmtojpeg: %: %.o $(NETPBMLIB) $(LIBOPT)
	$(LD) $(LDFLAGS) -o $@ $@.o \
	  `$(LIBOPT) $(NETPBMLIB) $(LIBOPTR) $(JPEGLIB)` \
	  $(MATHLIB) $(LDLIBS) $(RPATH) $(LADD)

# If URTLIB is BUNDLED_URTLIB, then we're responsible for building it, which
# means it needs to be a dependency:
ifeq ($(URTLIB), $(BUNDLED_URTLIB))
  URTLIBDEP = $(URTLIB)
endif

rletopnm pnmtorle: %: %.o $(NETPBMLIB) $(URTLIBDEP) $(LIBOPT)
	$(LD) $(LDFLAGS) -o $@ $@.o \
	  `$(LIBOPT) $(NETPBMLIB) $(URTLIB)` $(MATHLIB) $(LDLIBS) \
	   $(RPATH) $(LADD)

pnmtorast rasttopnm: %: %.o rast.o $(NETPBMLIB) $(LIBOPT)
	$(LD) $(LDFLAGS) -o $@ $@.o rast.o \
	  `$(LIBOPT) $(NETPBMLIB)` $(MATHLIB) $(LDLIBS) \
	   $(RPATH) $(LADD)

install.bin: install.bin.local
.PHONY: install.bin.local
install.bin.local: $(PKGDIR)/bin
# Remember that $(SYMLINK) might just be a copy command.
# backward compatibility: program used to be named pnmnoraw
	cd $(PKGDIR)/bin ; \
	$(SYMLINK) pnmtoplainpnm$(EXE) pnmnoraw
# backward compatibility: program used to be gemtopbm
	cd $(PKGDIR)/bin ; \
	$(SYMLINK) gemtopnm$(EXE) gemtopbm
# In October 2001, pnmtojpeg replaced ppmtojpeg
	cd $(PKGDIR)/bin ; \
	$(SYMLINK) pnmtojpeg$(EXE) ppmtojpeg
# In March 2002, bmptopnm replaced bmptoppm
	cd $(PKGDIR)/bin ; \
	$(SYMLINK) bmptopnm$(EXE) bmptoppm
# In May 2002, pamtouil replaced ppmtouil
	cd $(PKGDIR)/bin ; \
	$(SYMLINK) pamtouil$(EXE) ppmtouil
