SRCDIR = ..
SRCSUBDIR = $(SRCDIR)/buildtools
BUILDDIR = ..
include $(BUILDDIR)/Makefile.config

#libopt is a utility program used by the make files
libopt: libopt.o
	$(LD) $(LDFLAGS) -o $@ $< $(CDEBUG)
libopt.o: $(SRCSUBDIR)/libopt.c
	$(CC) -c $(CFLAGS) -DSHLIBPREFIXLIST="\"$(SHLIBPREFIXLIST)\"" -o $@ $<





.PHONY: clean
clean:
	rm -f libopt libopt.o
