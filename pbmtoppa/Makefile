SRCDIR = ..
include $(SRCDIR)/Makefile.config

CC=gcc
CFLAGS=-Wall -O2
LDFLAGS=

all: pbmtoppa

merge: pbmtoppa

pbmtoppa: pbmtoppa.o ppa.o pbm.o cutswath.o
	$(CC) $(LDFLAGS) -o pbmtoppa pbmtoppa.o ppa.o pbm.o cutswath.o

%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

install.bin: install.bin.common
install.lib:

BINARIES=pbmtoppa
MANUALS1=pbmtoppa

include $(SRCDIR)/Makefile.common

clean:
	rm -f *.o *.s *.i *~ pbmtoppa

