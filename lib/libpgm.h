/* libpgm.h - internal header file for libpgm portable graymap library
*/

#ifndef _LIBPGM_H_
#define _LIBPGM_H_

/* Here are some routines internal to the pgm, ppm, and pnm libraries. */

void
pgm_readpgminitrest(FILE * const file, 
                    int *  const colsP, 
                    int *  const rowsP, 
                    gray * const maxvalP);

gray
pgm_getrawsample(FILE * const file,
                 gray   const maxval);

void
pgm_writerawsample(FILE * const fileP,
                   gray   const val,
                   gray   const maxval);

#endif /*_LIBPGM_H_*/
