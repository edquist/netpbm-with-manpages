SRCDIR = ..
SRCSUBDIR = $(SRCDIR)/converter
BUILDDIR = ..

include $(BUILDDIR)/Makefile.config

SUBDIRS = pbm pgm ppm other

all: $(SUBDIRS:%=%/all)

%/all:
	$(MAKE) -C $(dir $@) $(notdir $@)

include $(SRCDIR)/Makefile.common
