SRCDIR = ..
SRCSUBDIR = $(SRCDIR)/buildtools
BUILDDIR = ..
include $(BUILDDIR)/Makefile.config

#libopt is a utility program used by the make files
libopt: libopt.o
	$(LD_FOR_BUILD) -o $@ $<
libopt.o: $(SRCSUBDIR)/libopt.c
	$(CC_FOR_BUILD) -c -DSHLIBPREFIXLIST="\"$(SHLIBPREFIXLIST)\"" -o $@ $<


include $(SRCDIR)/Makefile.common


clean: cleanlocal
.PHONY: cleanlocal
cleanlocal:
	rm -f libopt
