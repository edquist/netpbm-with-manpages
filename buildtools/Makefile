ifeq ($(SRCDIR)x,x)
  SRCDIR = $(CURDIR)/..
  BUILDDIR = $(SRCDIR)
endif
SUBDIR = buildtools
VPATH = .:$(SRCDIR)/$(SUBDIR)
include $(BUILDDIR)/Makefile.config

#libopt is a utility program used by the make files
libopt: libopt.o
	$(LD_FOR_BUILD) -o $@ $<
libopt.o: libopt.c
	$(CC_FOR_BUILD) -c -DSHLIBPREFIXLIST="\"$(SHLIBPREFIXLIST)\"" -o $@ $<


OMIT_BUILDTOOL_RULE = 1
include $(SRCDIR)/Makefile.common


clean: cleanlocal
.PHONY: cleanlocal
cleanlocal:
	rm -f libopt
