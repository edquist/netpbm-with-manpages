/*
 * Warning, this file was automatically created by the TIFF configure script
 * -- But then manually modified for use in Netpbm. --
 * VERSION:	 v3.5.4
 * DATE:	 Sat Mar 4 15:08:14 PST 2000
 * TARGET:	 i686-unknown-linux
 * CCOMPILER:	 /usr/bin/gcc/gcc-2.7.2
 */
#ifndef _PORT_
#define _PORT_ 1
/* For Netpbm, we include pm_config.h to get the __inline__ macro */
#include <pm_config.h>
#ifdef __cplusplus
extern "C" {
#endif
#define _BSD_SOURCE 1   /* Make u_long, etc. defined in sys/types.h */
#include <sys/types.h>
#define HOST_FILLORDER FILLORDER_MSB2LSB
#define HOST_BIGENDIAN	0
#define HAVE_MMAP 1
#include <stdio.h>
#include <unistd.h>
#include <string.h>
#include <stdlib.h>
#include <fcntl.h>
typedef double dblparam_t;
/* These don't work on Irix or Sun compiler, 
   which have no "inline" keyword.  Note that __inline__ is defined in 
   pm_config.h as a null string in these cases.
#ifdef __STRICT_ANSI__
#define	INLINE	__inline__
#else
#define	INLINE	inline
#endif
*/
#define INLINE __inline__
#define GLOBALDATA(TYPE,NAME)	extern TYPE NAME
#ifdef __cplusplus
}
#endif
#endif
