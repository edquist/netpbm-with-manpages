# 1 "pbmpage.c"
# 1 "/usr/include/libc/math.h" 1 3
 

















 






# 1 "/usr/include/libc/features.h" 1 3
 





















 




































 









 







 



 





 








 



































 
# 1 "/usr/include/libc/sys/cdefs.h" 1 3
 






















# 1 "/usr/include/libc/features.h" 1 3
 

















# 136 "/usr/include/libc/features.h" 3

# 24 "/usr/include/libc/sys/cdefs.h" 2 3










 


 


# 50 "/usr/include/libc/sys/cdefs.h" 3

   


















# 100 "/usr/include/libc/sys/cdefs.h" 3








 







 

typedef long double __long_double_t;

# 128 "/usr/include/libc/sys/cdefs.h" 3


 




 







 













# 134 "/usr/include/libc/features.h" 2 3



# 26 "/usr/include/libc/math.h" 2 3


 

 


 
extern   double acos  (double __x)   __attribute__ ((const)) ;
 
extern   double asin  (double __x)   __attribute__ ((const)) ;
 
extern   double atan  (double __x)   __attribute__ ((const)) ;

 
extern   double atan2  (double __y, double __x)   __attribute__ ((const)) ;


 
extern   double cos  (double __x)   __attribute__ ((const)) ;
 
extern   double sin  (double __x)   __attribute__ ((const)) ;
 
extern   double tan  (double __x)   __attribute__ ((const)) ;


 

 
extern   double cosh  (double __x)   __attribute__ ((const)) ;
 
extern   double sinh  (double __x)   __attribute__ ((const)) ;
 
extern   double tanh  (double __x)   __attribute__ ((const)) ;


 
extern   double acosh  (double __x)   __attribute__ ((const)) ;
 
extern   double asinh  (double __x)   __attribute__ ((const)) ;

 
extern   double atanh  (double __x)   __attribute__ ((const)) ;


 


 
extern   double exp  (double __x)   __attribute__ ((const)) ;

 
extern              double frexp  (double __x, int *__exp)  ;

 
extern   double ldexp  (double __x, int __exp)   __attribute__ ((const)) ;

 
extern   double log  (double __x)   __attribute__ ((const)) ;

 
extern   double log10  (double __x)   __attribute__ ((const)) ;

 
extern   double expm1  (double __x)   __attribute__ ((const)) ;

 
extern   double log1p  (double __x)   __attribute__ ((const)) ;

 
extern              double modf  (double __x, double *__iptr)  ;



 


 
extern   double pow  (double __x, double __y)   __attribute__ ((const)) ;

 
extern   double sqrt  (double __x)   __attribute__ ((const)) ;


 
extern   double cbrt   (double __x)   __attribute__ ((const)) ;


 


 
extern   double ceil  (double __x)   __attribute__ ((const)) ;

 
extern   double fabs  (double __x)   __attribute__ ((const)) ;

 
extern   double floor  (double __x)   __attribute__ ((const)) ;

 
extern   double fmod  (double __x, double __y)   __attribute__ ((const)) ;


 

extern   int __isinf  (double __value)   __attribute__ ((const)) ;

 
extern   int __isnan  (double __value)   __attribute__ ((const)) ;


 
extern   int __finite  (double __value)   __attribute__ ((const)) ;




 





extern double __infnan  (int __error)  ;

 
extern   double __copysign  (double __x,
					    double __y)   __attribute__ ((const)) ;

extern   __long_double_t __copysignl  (__long_double_t __x,
						      __long_double_t __y )   
     __attribute__ ((const)) ;
 


 

extern   double __rint  (double __x)   __attribute__ ((const)) ;
extern   double rint  (double __x)   __attribute__ ((const)) ;


 
extern   double hypot  (double __x, double __y)   __attribute__ ((const)) ;



extern   int isinf  (double __value)   __attribute__ ((const)) ;
extern   int isnan  (double __value)   __attribute__ ((const)) ;
extern   int finite  (double __value)   __attribute__ ((const)) ;
extern   double infnan  (int __error)   __attribute__ ((const)) ;
extern   double copysign  (double __x,
					  double __y)   __attribute__ ((const)) ;
extern   __long_double_t copysignl  (__long_double_t __x,
						    __long_double_t __y)  
     __attribute__ ((const)) ;
extern   double drem  (double __x, double __y)   __attribute__ ((const)) ;













 

 
extern   double pow2  (double __x)   __attribute__ ((const)) ;

 
extern   double pow10  (double __x)   __attribute__ ((const)) ;

 
extern   double erf   (double __x)   __attribute__ ((const)) ;

 
extern   double erfc   (double __x)   __attribute__ ((const)) ;

 
extern   double j0   (double __x)   __attribute__ ((const)) ;

 
extern   double j1   (double __x)   __attribute__ ((const)) ;

 
extern   double jn   (int __n, double __x)   __attribute__ ((const)) ;

 
extern   double lgamma   (double __x)   __attribute__ ((const)) ;

 
extern   double y0   (double __x)   __attribute__ ((const)) ;

 
extern   double y1   (double __x)   __attribute__ ((const)) ;

 
extern   double yn   (int __n, double __x)   __attribute__ ((const)) ;


extern   __long_double_t acosl  (__long_double_t __x)  ;
extern   __long_double_t asinl  (__long_double_t __x)  ;
extern   __long_double_t atanl  (__long_double_t __x)  ;
extern   __long_double_t cosl  (__long_double_t __x)  ;
extern   __long_double_t sinl  (__long_double_t __x)  ;
extern   __long_double_t tanl  (__long_double_t __x)  ;

extern   __long_double_t acoshl  (__long_double_t __x)  ;
extern   __long_double_t asinhl  (__long_double_t __x)  ;

extern   __long_double_t atanhl  (__long_double_t __x)  ;
extern   __long_double_t coshl  (__long_double_t __x)  ;
extern   __long_double_t sinhl  (__long_double_t __x)  ;
extern   __long_double_t tanhl  (__long_double_t __x)  ;
extern   __long_double_t expl  (__long_double_t __x)  ;
extern   __long_double_t expm1l  (__long_double_t __x)   __attribute__ ((const)) ;
extern __long_double_t frexpl  (__long_double_t __value, int *__exp)  ;
extern   __long_double_t ldexpl  (__long_double_t __x, int __exp)  ;
extern   __long_double_t logl  (__long_double_t __x)  ;
extern   __long_double_t log10l  (__long_double_t __x)  ;
extern __long_double_t modfl  (__long_double_t __value, __long_double_t * __ip)  ;
extern   __long_double_t powl  (__long_double_t __x, __long_double_t __y)  ;
extern   __long_double_t sqrtl  (__long_double_t __x)  ;

extern   __long_double_t atan2l  (__long_double_t __y, __long_double_t __x)  ;
extern   __long_double_t hypotl  (__long_double_t __x, __long_double_t __y)   __attribute__ ((const)) ;

extern   __long_double_t erfl  (__long_double_t __x)  ;
extern   __long_double_t erfcl  (__long_double_t __x)  ;
extern   __long_double_t lgammal  (__long_double_t __x)  ;
extern   __long_double_t j0l  (__long_double_t __x)  ;
extern   __long_double_t y0l  (__long_double_t __x)  ;
extern   __long_double_t j1l  (__long_double_t __x)  ;
extern   __long_double_t y1l  (__long_double_t __x)  ;
extern   __long_double_t jnl  (int __n, __long_double_t __x)  ;
extern   __long_double_t ynl  (int __n, __long_double_t __x)  ;
extern   __long_double_t cbrtl  (__long_double_t __x)  ;

extern   __long_double_t log1pl  (__long_double_t __x)  ;
extern   __long_double_t log2l  (__long_double_t __x)  ;
extern   __long_double_t pow2l  (__long_double_t __x)  ;
extern   __long_double_t pow10l  (__long_double_t __x)  ;

 
extern   __long_double_t ceill  (__long_double_t __x)   __attribute__ ((const)) ;

 
extern   __long_double_t fabsl  (__long_double_t __x)   __attribute__ ((const)) ;

 
extern   __long_double_t floorl  (__long_double_t __x)   __attribute__ ((const)) ;

 
extern   __long_double_t fmodl  (__long_double_t __x,
						__long_double_t __y)   __attribute__ ((const)) ;


 

extern   int __isinfl  (__long_double_t __value)   __attribute__ ((const)) ;

 
extern   int __isnanl  (__long_double_t __value)   __attribute__ ((const)) ;


 

extern int signgam;

 
# 1 "/usr/include/libc/huge_val.h" 1 3
 

























# 1 "/usr/include/libc/endian.h" 1 3
 





















 









 
# 1 "/usr/include/libc/bytesex.h" 1 3
















# 34 "/usr/include/libc/endian.h" 2 3

























# 27 "/usr/include/libc/huge_val.h" 2 3


 


























 






































# 302 "/usr/include/libc/math.h" 2 3


 

# 1 "/usr/include/libc/nan.h" 1 3
 























 












 

 

 

 



























# 86 "/usr/include/libc/nan.h" 3



# 306 "/usr/include/libc/math.h" 2 3


 
# 1 "/subsys/gcc/lib/i686-pc-linux-gnulibc1/2.95.2/include/float.h" 1 3
 



 

    


    


    


    


    


    


    


    


    


    


    



    


    


    


    


    


    


    


    


    



    


    


    



union __convert_long_double {
  unsigned __convert_long_double_i[4];
  long double __convert_long_double_d;
};


    


    


    


    


    


    




# 309 "/usr/include/libc/math.h" 2 3

# 1 "/usr/include/libc/values.h" 1 3
 






















   




























# 110 "/usr/include/libc/values.h" 3




















 
# 183 "/usr/include/libc/values.h" 3








# 310 "/usr/include/libc/math.h" 2 3































































# 1 "/usr/include/libc/ieee754.h" 1 3
 






















union ieee754_double
  {
    double d;
    
     
    struct
      {








	 
	unsigned int mantissa1:32;
	unsigned int mantissa0:20;
	unsigned int exponent:11;
	unsigned int negative:1;

      } ieee;
    struct
      {








	 
	unsigned int mantissa1:32;
	unsigned int mantissa0:19;
	unsigned int quiet_nan:1;
	unsigned int exponent:11;
	unsigned int negative:1;

      } ieee_nan;
  };




# 1 "/usr/include/libc/i386/ieeefp.h" 1 3
 




















union i387_float
  {
    float f;
    
     
    struct
      {
	unsigned int mantissa:23;
	unsigned int exponent:8;
	unsigned int negative:1;
      } i387;
     
    struct
      {
	unsigned int mantissa:22;
	unsigned int quiet_nan:1;
	unsigned int exponent:8;
	unsigned int negative:1;
      } i387_nan;
  };




# 69 "/usr/include/libc/ieee754.h" 2 3






# 373 "/usr/include/libc/math.h" 2 3

# 1 "/usr/include/libc/ieee854.h" 1 3
 






















union ieee854_double
  {
    long double d;
    
     
    struct
      {








	unsigned int mantissa1:32;
	unsigned int mantissa0:32;
	unsigned int exponent:15;
	unsigned int negative:1;
	unsigned int empty:16;

      } ieee;
    
     
    struct
      {
# 58 "/usr/include/libc/ieee854.h" 3


	unsigned int mantissa1:32;
	unsigned int mantissa0:30;
	unsigned int quiet_nan:1;
	unsigned int one:1;
	unsigned int exponent:15;
	unsigned int negative:1;
	unsigned int empty:16;

      } ieee_nan;
  };




# 374 "/usr/include/libc/math.h" 2 3


extern __inline   double __copysign  (double __x,
					    double __y)   
{
  union ieee754_double *__ux = (union ieee754_double *) &__x;
  union ieee754_double *__uy = (union ieee754_double *) &__y;

  __ux->ieee.negative = __uy->ieee.negative;

  return __x;
}

extern __inline   __long_double_t __copysignl  (__long_double_t __x, __long_double_t __y )   
{
  union ieee854_double *__ux = (union ieee854_double *) &__x;
  union ieee854_double *__uy = (union ieee854_double *) &__y;

  __ux->ieee.negative = __uy->ieee.negative;

  return __x;
}



# 1 "pbmpage.c" 2

# 1 "/usr/include/libc/stdio.h" 1 3
 



















 












# 1 "/usr/include/libc/libio.h" 1 3
 























 




# 1 "/usr/include/libc/_G_config.h" 1 3
  




















typedef long _G_clock_t;
typedef unsigned short _G_dev_t;
typedef long int _G_fpos_t;
typedef unsigned short _G_gid_t;
typedef unsigned long _G_ino_t;
typedef unsigned short _G_mode_t;
typedef unsigned short _G_nlink_t;
typedef long _G_off_t;
typedef int _G_pid_t;



typedef int _G_ptrdiff_t;
typedef unsigned long _G_sigset_t;



typedef unsigned int _G_size_t;
typedef long _G_time_t;
typedef unsigned short _G_uid_t;
typedef long int _G_wchar_t;
typedef int _G_ssize_t;
typedef int   _G_wint_t;
typedef void * _G_va_list;




typedef          int   _G_int8_t __attribute__((__mode__(__QI__)));
typedef unsigned int  _G_uint8_t __attribute__((__mode__(__QI__)));
typedef          int  _G_int16_t __attribute__((__mode__(__HI__)));
typedef unsigned int _G_uint16_t __attribute__((__mode__(__HI__)));
typedef          int  _G_int32_t __attribute__((__mode__(__SI__)));
typedef unsigned int _G_uint32_t __attribute__((__mode__(__SI__)));
typedef          int  _G_int64_t __attribute__((__mode__(__DI__)));
typedef unsigned int _G_uint64_t __attribute__((__mode__(__DI__)));








































# 30 "/usr/include/libc/libio.h" 2 3













# 51 "/usr/include/libc/libio.h" 3


# 63 "/usr/include/libc/libio.h" 3


 







































 























 

















 


struct _IO_lock_t {
  void *ptr;
  short int field1;
  short int field2;
};

 

struct _IO_jump_t;  struct _IO_FILE;

struct _IO_marker {
  struct _IO_marker *_next;
  struct _IO_FILE *_sbuf;
   

   
  int _pos;
# 176 "/usr/include/libc/libio.h" 3

};



struct _IO_FILE {







  int _flags;		 
   
  char* _IO_read_ptr;	 
  char* _IO_read_end;	 
  char* _IO_read_base;	 

  char* _IO_write_base;	 
  char* _IO_write_ptr;	 
  char* _IO_write_end;	 
  char* _IO_buf_base;	 
  char* _IO_buf_end;	 
   
  char *_IO_save_base;  
  char *_IO_backup_base;   
  char *_IO_save_end;  

  struct _IO_marker *_markers;
  
  struct _IO_FILE *_chain;
  
  int _fileno;
  int _blksize;
  _G_off_t  _offset;
  

   
  unsigned short _cur_column;
  char _unused;
  char _shortbuf[1];
  
   

  struct _IO_lock_t _IO_lock;
};


typedef struct _IO_FILE _IO_FILE;


struct _IO_FILE_plus;
extern struct _IO_FILE_plus _IO_stdin_, _IO_stdout_, _IO_stderr_;








extern int __underflow  (_IO_FILE*)  ;
extern int __uflow  (_IO_FILE*)  ;
extern int __overflow  (_IO_FILE*, int)  ;

















 



extern int _IO_vfscanf  (_IO_FILE*, const char*, _G_va_list , int*)  ;
extern int _IO_vfprintf  (_IO_FILE*, const char*, _G_va_list )  ;
extern _G_ssize_t  _IO_padn  (_IO_FILE *, int, _G_ssize_t )  ;
extern _G_size_t  _IO_sgetn  (_IO_FILE *, void*, _G_size_t )  ;

extern _G_fpos_t  _IO_seekoff  (_IO_FILE*, _G_off_t , int, int)  ;
extern _G_fpos_t  _IO_seekpos  (_IO_FILE*, _G_fpos_t , int)  ;

extern void _IO_free_backup_area  (_IO_FILE*)  ;






# 34 "/usr/include/libc/stdio.h" 2 3

























  











typedef _G_size_t  size_t;




typedef struct _IO_FILE FILE;
typedef _G_fpos_t  fpos_t;




 








 

extern FILE *stdin, *stdout, *stderr;

# 104 "/usr/include/libc/stdio.h" 3








 

extern void clearerr  (FILE*)  ;
extern int fclose  (FILE*)  ;
extern int feof  (FILE*)  ;
extern int ferror  (FILE*)  ;
extern int fflush  (FILE*)  ;
extern int fgetc  (FILE *)  ;
extern int fgetpos  (FILE* fp, fpos_t *pos)  ;
extern char* fgets  (char*, int, FILE*)  ;
extern FILE* fopen  (__const char*, __const char*)  ;
extern int fprintf  (FILE*, __const char* format, ...)  ;
extern int fputc  (int, FILE*)  ;
extern int fputs  (__const char *str, FILE *fp)  ;
extern size_t fread  (void*, size_t, size_t, FILE*)  ;
extern FILE* freopen  (__const char*, __const char*, FILE*)  ;
extern int fscanf  (FILE *fp, __const char* format, ...)  ;
extern int fseek  (FILE* fp, long int offset, int whence)  ;
extern int fsetpos  (FILE* fp, __const fpos_t *pos)  ;
extern long int ftell  (FILE* fp)  ;
extern size_t fwrite  (__const void*, size_t, size_t, FILE*)  ;
extern int getc  (FILE *)  ;
extern int getchar  (void)  ;
extern char* gets  (char*)  ;
extern void perror  (__const char *)  ;
extern int printf  (__const char* format, ...)  ;
extern int putc  (int, FILE *)  ;
extern int putchar  (int)  ;
extern int puts  (__const char *str)  ;
extern int remove  (__const char*)  ;
extern int rename  (__const char* _old, __const char* _new)  ;
extern void rewind  (FILE*)  ;
extern int scanf  (__const char* format, ...)  ;
extern void setbuf  (FILE*, char*)  ;
extern void setlinebuf  (FILE*)  ;
extern void setbuffer  (FILE*, char*, int)  ;
extern int setvbuf  (FILE*, char*, int mode, size_t size)  ;
extern int sprintf  (char*, __const char* format, ...)  ;
extern int sscanf  (__const char* string, __const char* format, ...)  ;
extern FILE* tmpfile  (void)  ;
extern char* tmpnam  (char*)  ;
extern int ungetc  (int c, FILE* fp)  ;
extern int vfprintf  (FILE *fp, char __const *fmt0, _G_va_list)  ;
extern int vprintf  (char __const *fmt, _G_va_list)  ;
extern int vsprintf  (char* string, __const char* format, _G_va_list)  ;


extern int vfscanf  (FILE*, __const char *, _G_va_list)  ;
extern int vscanf  (__const char *, _G_va_list)  ;
extern int vsscanf  (__const char *, __const char *, _G_va_list)  ;

extern int getw  (FILE*)  ;
extern int putw  (int, FILE*)  ;

extern char* tempnam  (__const char *__dir, __const char *__pfx)  ;





extern int sys_nerr;
extern char *sys_errlist[];


extern int _sys_nerr;
extern char *_sys_errlist[];

 

 
extern void psignal  (int __sig, __const char *__s)  ;







extern _G_ssize_t  getdelim  (char **, size_t *, int, FILE*)  ;





extern int snprintf  (char *, size_t, const char *, ...)  ;
extern int vsnprintf  (char *, size_t, const char *, _G_va_list)  ;

extern int asprintf  (char **, const char *, ...)  ;
extern int vasprintf  (char **, const char *, _G_va_list)  ;



extern FILE *fdopen  (int, __const char *)  ;
extern int fileno  (FILE*)  ;
extern FILE* popen  (__const char*, __const char*)  ;
extern int pclose  (FILE*)  ;


extern int __underflow  (struct _IO_FILE*)  ;
extern int __overflow  (struct _IO_FILE*, int)  ;

# 226 "/usr/include/libc/stdio.h" 3











 


# 2 "pbmpage.c" 2

# 1 "/usr/include/libc/stdlib.h" 1 3
 

















 



 






 



# 1 "/subsys/gcc/lib/i686-pc-linux-gnulibc1/2.95.2/include/stddef.h" 1 3






 


# 19 "/subsys/gcc/lib/i686-pc-linux-gnulibc1/2.95.2/include/stddef.h" 3



 


 





 


# 61 "/subsys/gcc/lib/i686-pc-linux-gnulibc1/2.95.2/include/stddef.h" 3


 





 


















 





 

 

# 131 "/subsys/gcc/lib/i686-pc-linux-gnulibc1/2.95.2/include/stddef.h" 3


 

 



# 187 "/subsys/gcc/lib/i686-pc-linux-gnulibc1/2.95.2/include/stddef.h" 3






 




 





























 


























typedef long int wchar_t;

















# 283 "/subsys/gcc/lib/i686-pc-linux-gnulibc1/2.95.2/include/stddef.h" 3


 

 

# 317 "/subsys/gcc/lib/i686-pc-linux-gnulibc1/2.95.2/include/stddef.h" 3




 





















# 34 "/usr/include/libc/stdlib.h" 2 3


 





# 1 "/usr/include/libc/errno.h" 1 3
 

















 







# 1 "/usr/include/linux/errno.h" 1 3



# 1 "/usr/include/asm/errno.h" 1 3




































































































































# 4 "/usr/include/linux/errno.h" 2 3


# 14 "/usr/include/linux/errno.h" 3



# 27 "/usr/include/libc/errno.h" 2 3



extern int sys_nerr;
extern char *sys_errlist[];


extern int _sys_nerr;
extern char *_sys_errlist[];


 

extern void	perror  (__const char* __s)  ;
extern char*	strerror  (int __errno)  ;





extern int errno;






 


# 42 "/usr/include/libc/stdlib.h" 2 3


 

 
typedef struct
  {
    int quot;			 
    int rem;			 
  } div_t;

 
typedef struct
  {
    long int quot;		 
    long int rem;		 
  } ldiv_t;


 





 





 




 
extern double atof  (__const char *__nptr)  ;
 
extern int atoi  (__const char *__nptr)  ;
 
extern long int atol  (__const char *__nptr)  ;

 
extern long long int atoq  (__const char *__nptr)  ;


 
extern float strtof  (__const char *__nptr, char **__endptr)  ;
 
extern double strtod  (__const char *__nptr, char **__endptr)  ;

 
extern __long_double_t strtold  (__const char *__nptr, char **__endptr)  ;

 
extern long int strtol  (__const char *__nptr, char **__endptr,
			     int __base)  ;
 
extern unsigned long int strtoul  (__const char *__nptr,
				       char **__endptr, int __base)  ;

 
extern long long int strtoq  (__const char *__nptr, char **__endptr,
				int __base)  ;
 
extern unsigned long long int strtouq  (__const char *__nptr,
					char **__endptr, int __base)  ;


 


extern double __strtod_internal (__const char *__nptr,
				 char **__endptr, int __group);
extern float __strtof_internal (__const char *__nptr, char **__endptr,
				int __group);
extern __long_double_t __strtold_internal (__const char *__nptr,
					   char **__endptr, int __group);
extern long int __strtol_internal (__const char *__nptr, char **__endptr,
				   int __base, int __group);
extern unsigned long int __strtoul_internal (__const char *__nptr,
					     char **__endptr, int __base,
					     int __group);

extern long long int __strtoq_internal (__const char *__nptr, char **__endptr,
					int __base, int __group);
extern unsigned long long int __strtouq_internal (__const char *__nptr,
						  char **__endptr, int __base,
						  int __group);



 

extern __inline double strtod (__const char *__nptr, char **__endptr)
{ return __strtod_internal (__nptr, __endptr, 0); }
extern __inline long int strtol (__const char *__nptr,
				 char **__endptr, int __base)
{ return __strtol_internal (__nptr, __endptr, __base, 0); }
extern __inline unsigned long int strtoul (__const char *__nptr,
					   char **__endptr, int __base)
{ return __strtoul_internal (__nptr, __endptr, __base, 0); }

extern __inline float strtof (__const char *__nptr, char **__endptr)
{ return __strtof_internal (__nptr, __endptr, 0); }
extern __inline __long_double_t strtold (__const char *__nptr, char **__endptr)
{ return __strtold_internal (__nptr, __endptr, 0); }


extern __inline long long int strtoq (__const char *__nptr, char **__endptr,
                                      int __base)
{ return __strtoq_internal (__nptr, __endptr, __base, 0); }
extern __inline unsigned long long int strtouq (__const char *__nptr,
                                            char **__endptr, int __base)
{ return __strtouq_internal (__nptr, __endptr, __base, 0); }


extern __inline double atof (__const char *__nptr)
{ return strtod(__nptr, (char **) ((void *)0) ); }
extern __inline int atoi (__const char *__nptr)
{ return (int) strtol (__nptr, (char **) ((void *)0) , 10); }
extern __inline long int atol (__const char *__nptr)
{ return strtol (__nptr, (char **) ((void *)0) , 10); }

extern __inline long long int atoq (__const char *__nptr)
{ return strtoq(__nptr, (char **) ((void *)0) , 10); }




 
extern int rand  (void)  ;
 
extern void srand  (unsigned int __seed)  ;

 



 
extern long int __random  (void)  ;
 
extern void __srandom  (unsigned int __seed)  ;

 



extern void *  __initstate  (unsigned int __seed, void *  __statebuf,
				 size_t __statelen)  ;
 

extern void *  __setstate  (void *  __statebuf)  ;


extern long int random  (void)  ;
extern void srandom  (unsigned int __seed)  ;
extern void *  initstate  (unsigned int __seed, void *  __statebuf,
			       size_t __statelen)  ;
extern void *  setstate  (void *  __statebuf)  ;


extern __inline long int random (void)
{ return __random(); }
extern __inline void srandom (unsigned int __seed)
{ __srandom(__seed); }
extern __inline void *  initstate (unsigned int __seed,
				   void *  __statebuf, size_t __statelen)
{ return __initstate (__seed, __statebuf, __statelen); }
extern __inline void *  setstate (void *  __statebuf)
{ return __setstate (__statebuf); }




 
extern void *  malloc  (size_t __size)  ;
 

extern void *  realloc  (void *  __ptr, size_t __size)  ;
 
extern void *  calloc  (size_t __nmemb, size_t __size)  ;
 
extern void free  (void *  __ptr)  ;


 
extern void cfree  (void *  __ptr)  ;



# 1 "/usr/include/libc/alloca.h" 1 3
 






















# 1 "/subsys/gcc/lib/i686-pc-linux-gnulibc1/2.95.2/include/stddef.h" 1 3






 


# 19 "/subsys/gcc/lib/i686-pc-linux-gnulibc1/2.95.2/include/stddef.h" 3



 


 





 


# 61 "/subsys/gcc/lib/i686-pc-linux-gnulibc1/2.95.2/include/stddef.h" 3


 





 


















 





 

 

# 131 "/subsys/gcc/lib/i686-pc-linux-gnulibc1/2.95.2/include/stddef.h" 3


 

 



# 187 "/subsys/gcc/lib/i686-pc-linux-gnulibc1/2.95.2/include/stddef.h" 3






 




 

# 271 "/subsys/gcc/lib/i686-pc-linux-gnulibc1/2.95.2/include/stddef.h" 3


# 283 "/subsys/gcc/lib/i686-pc-linux-gnulibc1/2.95.2/include/stddef.h" 3


 

 

# 317 "/subsys/gcc/lib/i686-pc-linux-gnulibc1/2.95.2/include/stddef.h" 3




 





















# 24 "/usr/include/libc/alloca.h" 2 3


 

 



 
extern void *  __alloca  (size_t __size)  ;

 










 


# 234 "/usr/include/libc/stdlib.h" 2 3




 
extern void *  valloc  (size_t __size)  ;



 
extern   void abort  (void)  ;


 
extern int atexit  (void (*__func) (void))  ;


 

extern int on_exit  (void (*__func) (int __status, void *  __arg),
			 void *  __arg)  ;


 


extern   void exit  (int __status)  ;


 
extern char *getenv  (__const char *__name)  ;


 
 

extern int putenv  (__const char *__string)  ;



 

extern int setenv  (__const char *__name, __const char *__value,
			int __replace)  ;


 
extern int system  (__const char *__command)  ;




 
typedef int (*__compar_fn_t)  (__const void * , __const void * )  ;



typedef __compar_fn_t comparison_fn_t;


 

extern void *  bsearch  (__const void *  __key, __const void *  __base,
			     size_t __nmemb, size_t __size,
			     __compar_fn_t __compar)  ;

 

extern void qsort  (void *  __base, size_t __nmemb, size_t __size,
			__compar_fn_t __compar)  ;


# 314 "/usr/include/libc/stdlib.h" 3


 
extern   int abs  (int __x)  ;
extern   long int labs  (long int __x)  ;


 

 
extern   div_t div  (int __numer, int __denom)  ;
extern   ldiv_t ldiv  (long int __numer, long int __denom)  ;


 

extern int mblen  (__const char *__s, size_t __n)  ;
 

extern int mbtowc  (wchar_t * __pwc, __const char *__s, size_t __n)  ;
 

extern int wctomb  (char *__s, wchar_t __wchar)  ;


extern __inline int mblen (__const char *__s, size_t __n)
{ return mbtowc ((wchar_t *) ((void *)0) , __s, __n); }



 
extern size_t mbstowcs  (wchar_t * __pwcs, __const char *__s, size_t __n)  ;
 
extern size_t wcstombs  (char *__s, __const wchar_t * __pwcs, size_t __n)  ;

 




 





 
# 375 "/usr/include/libc/stdlib.h" 3


 


extern char **environ;
extern char **__environ;

extern void*	memalign  (size_t __alignment, size_t __size)  ;

extern char*	ecvt  (double __value, size_t __ndigit, int *__decpt,
			int *__sign)  ;
extern char*	fcvt  (double __value, size_t __ndigit, int *__decpt,
			int *__sign)  ;
extern char*	gcvt  (double __value, size_t __ndigit, char *__buf)  ;

extern double	drand48  (void)  ;
extern double	erand48  (unsigned short int __xsubi[3])  ;
extern long int	lrand48  (void)  ;
extern long int	nrand48  (unsigned short int __xsubi[3])  ;
extern long int	mrand48  (void)  ;
extern long int	jrand48  (unsigned short int __xsubi[3])  ;
extern void	srand48  (long int __seedval)  ;
extern unsigned short int
			*seed48  (unsigned short int __seed16v[3])  ;
extern void	lcong48  (unsigned short int __param[7])  ;

extern int	setenv  (__const char *__name, __const char *__value,
			int __overwrite)  ;
extern void	unsetenv  (__const char *__name)  ;

struct qelem {
  struct qelem *q_forw;
  struct qelem *q_back;
  char q_data[1];
};

extern void insque  (struct qelem *__elem, struct qelem *__prev)  ;
extern void remque  (struct qelem *__elem)  ;



 


# 3 "pbmpage.c" 2

# 1 "pbm.h" 1
 





# 1 "../pbmplus.h" 1
 














# 1 "/usr/include/libc/sys/types.h" 1 3



# 1 "/usr/include/linux/types.h" 1 3




# 13 "/usr/include/linux/types.h" 3



# 1 "/usr/include/linux/posix_types.h" 1 3



 









 










 


















typedef struct {
	unsigned long fds_bits [(1024 / (8 * sizeof(unsigned long)) ) ];
} __kernel_fd_set;

# 1 "/subsys/gcc/lib/i686-pc-linux-gnulibc1/2.95.2/include/asm/posix_types.h" 1 3
 


# 1 "/usr/include/asm/posix_types.h" 1 3



 





typedef unsigned short	__kernel_dev_t;
typedef unsigned long	__kernel_ino_t;
typedef unsigned short	__kernel_mode_t;
typedef unsigned short	__kernel_nlink_t;
typedef long		__kernel_off_t;
typedef int		__kernel_pid_t;
typedef unsigned short	__kernel_uid_t;
typedef unsigned short	__kernel_gid_t;
typedef unsigned int	__kernel_size_t;
typedef int		__kernel_ssize_t;
typedef int		__kernel_ptrdiff_t;
typedef long		__kernel_time_t;
typedef long		__kernel_clock_t;
typedef int		__kernel_daddr_t;
typedef char *		__kernel_caddr_t;


typedef long long	__kernel_loff_t;


typedef struct {



	int	__val[2];

} __kernel_fsid_t;



























# 4 "/subsys/gcc/lib/i686-pc-linux-gnulibc1/2.95.2/include/asm/posix_types.h" 2 3
















# 48 "/usr/include/linux/posix_types.h" 2 3



# 16 "/usr/include/linux/types.h" 2 3

# 1 "/usr/include/asm/types.h" 1 3



typedef unsigned short umode_t;

 




typedef __signed__ char __s8;
typedef unsigned char __u8;

typedef __signed__ short __s16;
typedef unsigned short __u16;

typedef __signed__ int __s32;
typedef unsigned int __u32;


typedef __signed__ long long __s64;
typedef unsigned long long __u64;


 


# 42 "/usr/include/asm/types.h" 3



# 17 "/usr/include/linux/types.h" 2 3




typedef __kernel_fd_set		fd_set;
typedef __kernel_dev_t		dev_t;
typedef __kernel_ino_t		ino_t;
typedef __kernel_mode_t		mode_t;
typedef __kernel_nlink_t	nlink_t;
typedef __kernel_off_t		off_t;
typedef __kernel_pid_t		pid_t;
typedef __kernel_uid_t		uid_t;
typedef __kernel_gid_t		gid_t;
typedef __kernel_daddr_t	daddr_t;


typedef __kernel_loff_t		loff_t;


 










typedef __kernel_ssize_t	ssize_t;




typedef __kernel_ptrdiff_t	ptrdiff_t;




typedef __kernel_time_t		time_t;




typedef __kernel_clock_t	clock_t;




typedef __kernel_caddr_t	caddr_t;


 
typedef unsigned char		u_char;
typedef unsigned short		u_short;
typedef unsigned int		u_int;
typedef unsigned long		u_long;

 
typedef unsigned char		unchar;
typedef unsigned short		ushort;
typedef unsigned int		uint;
typedef unsigned long		ulong;



 




struct ustat {
	__kernel_daddr_t	f_tfree;
	__kernel_ino_t		f_tinode;
	char			f_fname[6];
	char			f_fpack[6];
};


# 4 "/usr/include/libc/sys/types.h" 2 3

# 1 "/usr/include/libc/sys/bitypes.h" 1 3
 



 






















































 













	 



	typedef   char            int8_t;
	typedef unsigned char            u_int8_t;
	typedef short                     int16_t;
	typedef unsigned short          u_int16_t;
	typedef int                       int32_t;
	typedef unsigned int            u_int32_t;


	typedef long long                 int64_t;
	typedef unsigned long long      u_int64_t;




 
# 5 "/usr/include/libc/sys/types.h" 2 3










 
typedef unsigned long fd_mask;


# 16 "../pbmplus.h" 2

# 1 "/usr/include/libc/ctype.h" 1 3
 

















 








 




 

 














enum
{
  _ISupper = ( 0  < 8 ? ((1 <<  0 ) << 8) : ((1 <<  0 ) >> 8)) ,	 
  _ISlower = ( 1  < 8 ? ((1 <<  1 ) << 8) : ((1 <<  1 ) >> 8)) ,	 
  _ISalpha = ( 2  < 8 ? ((1 <<  2 ) << 8) : ((1 <<  2 ) >> 8)) ,	 
  _ISdigit = ( 3  < 8 ? ((1 <<  3 ) << 8) : ((1 <<  3 ) >> 8)) ,	 
  _ISxdigit = ( 4  < 8 ? ((1 <<  4 ) << 8) : ((1 <<  4 ) >> 8)) ,	 
  _ISspace = ( 5  < 8 ? ((1 <<  5 ) << 8) : ((1 <<  5 ) >> 8)) ,	 
  _ISprint = ( 6  < 8 ? ((1 <<  6 ) << 8) : ((1 <<  6 ) >> 8)) ,	 
  _ISgraph = ( 7  < 8 ? ((1 <<  7 ) << 8) : ((1 <<  7 ) >> 8)) ,	 
  _ISblank = ( 8  < 8 ? ((1 <<  8 ) << 8) : ((1 <<  8 ) >> 8)) ,	 
  _IScntrl = ( 9  < 8 ? ((1 <<  9 ) << 8) : ((1 <<  9 ) >> 8)) ,	 
  _ISpunct = ( 10  < 8 ? ((1 <<  10 ) << 8) : ((1 <<  10 ) >> 8)) ,	 

   

  _ISalnum = _ISalpha | _ISdigit	 
};

 









extern __const unsigned short int *__ctype_b;	 
extern __const int *__ctype_tolower;  
extern __const int *__ctype_toupper;  

















 



extern int  isalnum   (int)   ;
extern int  isalpha   (int)   ;
extern int  iscntrl   (int)   ;
extern int  isdigit   (int)   ;
extern int  islower   (int)   ;
extern int  isgraph   (int)   ;
extern int  isprint   (int)   ;
extern int  ispunct   (int)   ;
extern int  isspace   (int)   ;
extern int  isupper   (int)   ;
extern int  isxdigit   (int)   ;


extern int  isblank   (int)   ;



 
extern int tolower  (int __c)  ;

 
extern int toupper  (int __c)  ;




 

extern int isascii  (int __c)  ;

 

extern int toascii  (int __c)  ;




 
extern int  _toupper   (int)   ;
extern int  _tolower   (int)   ;





























 


# 17 "../pbmplus.h" 2















 





 
 
 


 






 





 








 





 

 














 

 
 

# 120 "../pbmplus.h"


# 1 "/usr/include/libc/fcntl.h" 1 3
 

















 








# 1 "/usr/include/libc/gnu/types.h" 1 3
 






















 
typedef unsigned char __u_char;
typedef unsigned short __u_short;
typedef unsigned int __u_int;
typedef unsigned long __u_long;
typedef struct
{
  long val[2];
} __quad;
typedef struct
{
  __u_long val[2];
} __u_quad;


typedef unsigned short __dev_t;	 
typedef unsigned short __gid_t;	 
typedef unsigned short __uid_t;	 
typedef unsigned short __mode_t; 
typedef long	__daddr_t;	 
typedef long	__off_t;	 
typedef long long __loff_t;	 
typedef unsigned long __ino_t;	 
typedef unsigned short __nlink_t;	 
typedef long	__time_t;
# 59 "/usr/include/libc/gnu/types.h" 3


typedef int __pid_t;		 
typedef int __ssize_t;		 
typedef __quad __fsid_t;	 

 
typedef char *__caddr_t;
typedef long int __swblk_t;	 


 







typedef struct __fd_set {
        unsigned long fds_bits [(1024 / (8 * sizeof(unsigned long)) ) ];
} __fd_set;


# 110 "/usr/include/libc/gnu/types.h" 3


# 134 "/usr/include/libc/gnu/types.h" 3



# 28 "/usr/include/libc/fcntl.h" 2 3

# 1 "/usr/include/linux/fcntl.h" 1 3



# 1 "/usr/include/asm/fcntl.h" 1 3



 



























 


 




 



 






struct flock {
	short l_type;
	short l_whence;
	off_t l_start;
	off_t l_len;
	pid_t l_pid;
};


# 4 "/usr/include/linux/fcntl.h" 2 3



# 29 "/usr/include/libc/fcntl.h" 2 3






 

 


extern int creat  (__const char * __filename, mode_t __mode)  ;

 

extern int fcntl  (int __fildes,int __cmd, ...)  ;
extern int __fcntl  (int __fildes,int __cmd, ...)  ;

 


extern int open  (__const char * __filename, int __flags, ...)  ;
extern int __open  (__const char * __filename, int __flags, ...)  ;


 



 








extern int lockf  (int __fd, int __cmd, __off_t __len)  ;


 


# 122 "../pbmplus.h" 2

# 1 "/usr/include/libc/time.h" 1 3
 

















 


































struct tm {
	int tm_sec;
	int tm_min;
	int tm_hour;
	int tm_mday;
	int tm_mon;
	int tm_year;
	int tm_wday;
	int tm_yday;
	int tm_isdst;
	 
	long int __tm_gmtoff__;
	__const char *__tm_zone__;
};




extern char *tzname[2];
extern int daylight;
extern long int timezone;

 

extern int	stime  (time_t* __tptr)  ;

extern clock_t	clock  (void)  ;
extern time_t	time  (time_t * __tp)  ;
extern   double difftime  (time_t __time2,
					  time_t __time1)   __attribute__ ((const)) ;
extern time_t	mktime  (struct tm * __tp)  ;

extern char *	asctime  (__const struct tm * __tp)  ;
extern char *	ctime  (__const time_t * __tp)  ;
extern size_t	strftime  (char * __s, size_t __smax,
			__const char * __fmt, __const struct tm * __tp)  ;
extern char *	strptime  (char * __s, __const char * __fmt,
			struct tm * __tm)  ;

extern void	tzset  (void)  ;

extern struct tm*	gmtime  (__const time_t *__tp)  ;
extern struct tm*	localtime  (__const time_t * __tp)  ;


 


 
extern time_t timegm  (struct tm *__tp)  ;
    
 
extern time_t timelocal  (struct tm *__tp)  ;












 


# 123 "../pbmplus.h" 2

# 1 "/usr/include/libc/stdlib.h" 1 3
 

















 



 
# 419 "/usr/include/libc/stdlib.h" 3

# 124 "../pbmplus.h" 2

# 1 "/usr/include/libc/unistd.h" 1 3
 

















 








 

 


 


 




 



 



 



 




 


























# 1 "/usr/include/libc/posix_opt.h" 1 3



 


 


 




 




























# 85 "/usr/include/libc/unistd.h" 2 3



 





 









# 1 "/subsys/gcc/lib/i686-pc-linux-gnulibc1/2.95.2/include/stddef.h" 1 3






 


# 19 "/subsys/gcc/lib/i686-pc-linux-gnulibc1/2.95.2/include/stddef.h" 3



 


 





 


# 61 "/subsys/gcc/lib/i686-pc-linux-gnulibc1/2.95.2/include/stddef.h" 3


 





 


















 





 

 

# 131 "/subsys/gcc/lib/i686-pc-linux-gnulibc1/2.95.2/include/stddef.h" 3


 

 



# 187 "/subsys/gcc/lib/i686-pc-linux-gnulibc1/2.95.2/include/stddef.h" 3






 




 

# 271 "/subsys/gcc/lib/i686-pc-linux-gnulibc1/2.95.2/include/stddef.h" 3


# 283 "/subsys/gcc/lib/i686-pc-linux-gnulibc1/2.95.2/include/stddef.h" 3


 

 

# 317 "/subsys/gcc/lib/i686-pc-linux-gnulibc1/2.95.2/include/stddef.h" 3




 





















# 104 "/usr/include/libc/unistd.h" 2 3



 






 
extern int __access  (__const char *__name, int __type)  ;
extern int access  (__const char *__name, int __type)  ;


 






 




extern __off_t __lseek  (int __fd, __off_t __offset, int __whence)  ;
extern __off_t lseek  (int __fd, __off_t __offset, int __whence)  ;


 
extern __loff_t __llseek  (int __fd, __loff_t __offset, int __whence)  ;
extern __loff_t llseek  (int __fd, __loff_t __offset, int __whence)  ;


 
extern int __close  (int __fd)  ;
extern int close  (int __fd)  ;

 

extern ssize_t __read  (int __fd, void *  __buf, size_t __nbytes)  ;
extern ssize_t read  (int __fd, void *  __buf, size_t __nbytes)  ;

 
extern ssize_t __write  (int __fd, __const void *  __buf, size_t __n)  ;
extern ssize_t write  (int __fd, __const void *  __buf, size_t __n)  ;


 



extern int __pipe  (int __pipedes[2])  ;
extern int pipe  (int __pipedes[2])  ;

 






extern unsigned int alarm  (unsigned int __seconds)  ;

 






extern unsigned int sleep  (unsigned int __seconds)  ;


 

extern int pause  (void)  ;


 
extern int __chown  (__const char *__file,
			 __uid_t __owner, __gid_t __group)  ;
extern int chown  (__const char *__file,
		       __uid_t __owner, __gid_t __group)  ;


 
extern int __fchown  (int __fd,
			  __uid_t __owner, __gid_t __group)  ;
extern int fchown  (int __fd,
			__uid_t __owner, __gid_t __group)  ;
 

extern int __fchdir  (int __fd)  ;
extern int fchdir  (int __fd)  ;


 
extern int __chdir  (__const char *__path)  ;
extern int chdir  (__const char *__path)  ;

 






extern char *getcwd  (char *__buf, size_t __size)  ;


 


extern char *get_current_dir_name  (void)  ;



 


extern char *getwd  (char __buf [])  ;



 
extern int __dup  (int __fd)  ;
extern int dup  (int __fd)  ;

 
extern int __dup2  (int __fd, int __fd2)  ;
extern int dup2  (int __fd, int __fd2)  ;

 
extern char **__environ;
extern char **environ;


 

extern int __execve  (__const char *__path, char *__const __argv[],
			  char *__const __envp[])  ;
extern int execve  (__const char *__path, char *__const __argv[],
			char *__const __envp[])  ;

 
extern int execv  (__const char *__path, char *__const __argv[])  ;

 

extern int execle  (__const char *__path, __const char *__arg,...)  ;

 

extern int execl  (__const char *__path, __const char *__arg,...)  ;

 

extern int execvp  (__const char *__file, char *__const __argv[])  ;

 


extern int execlp  (__const char *__file, __const char *arg,...)  ;


 
extern   void _exit  (int __status)   __attribute__ ((noreturn)) ;


 



# 1 "/usr/include/libc/confname.h" 1 3
 





















 
enum
  {
    _PC_LINK_MAX



    ,
    _PC_MAX_CANON,
    _PC_MAX_INPUT,
    _PC_NAME_MAX,
    _PC_PATH_MAX,
    _PC_PIPE_BUF,

    _PC_CHOWN_RESTRICTED,

    _PC_NO_TRUNC,
    _PC_VDISABLE




  };

 
enum
  {
    _SC_ARG_MAX



    ,
    _SC_CHILD_MAX,
    _SC_CLK_TCK,
    _SC_NGROUPS_MAX,
    _SC_OPEN_MAX,


    _SC_STREAM_MAX,
    _SC_TZNAME_MAX,

    _SC_JOB_CONTROL,
    _SC_SAVED_IDS,
    _SC_VERSION,




    _SC_PAGESIZE,





     

    _SC_BC_BASE_MAX,
    _SC_BC_DIM_MAX,
    _SC_BC_SCALE_MAX,
    _SC_BC_STRING_MAX,
    _SC_COLL_WEIGHTS_MAX,
    _SC_EQUIV_CLASS_MAX,
    _SC_EXPR_NEST_MAX,
    _SC_LINE_MAX,
    _SC_RE_DUP_MAX,

    _SC_2_VERSION,
    _SC_2_C_BIND,
    _SC_2_C_DEV,
    _SC_2_FORT_DEV,
    _SC_2_FORT_RUN,
    _SC_2_SW_DEV,
    _SC_2_LOCALEDEF
  };


 
enum
  {
    _CS_PATH			 
  };



# 280 "/usr/include/libc/unistd.h" 2 3


 
extern long int __pathconf  (__const char *__path, int __name)  ;
extern long int pathconf  (__const char *__path, int __name)  ;

 
extern long int __fpathconf  (int __fd, int __name)  ;
extern long int fpathconf  (int __fd, int __name)  ;


 
extern long int __sysconf  (int __name)  ;
extern long int sysconf  (int __name)  ;


 
extern size_t confstr  (int __name, char *__buf, size_t __len)  ;



 
extern __pid_t __getpid  (void)  ;
extern __pid_t getpid  (void)  ;

 
extern __pid_t __getppid  (void)  ;
extern __pid_t getppid  (void)  ;



 


extern __pid_t getpgid  (__pid_t __pid)  ;

 
extern __pid_t getpgrp  (void)  ;

 


extern int setpgid  (__pid_t __pid, __pid_t __pgid)  ;

extern int setpgrp  (void)  ;

# 350 "/usr/include/libc/unistd.h" 3


 


extern __pid_t __setsid  (void)  ;
extern __pid_t setsid  (void)  ;

extern __pid_t __getsid  (__pid_t __pid)  ;
extern __pid_t getsid  (__pid_t __pid)  ;

 
extern __uid_t __getuid  (void)  ;
extern __uid_t getuid  (void)  ;

 
extern __uid_t __geteuid  (void)  ;
extern __uid_t geteuid  (void)  ;

 
extern __gid_t __getgid  (void)  ;
extern __gid_t getgid  (void)  ;

 
extern __gid_t __getegid  (void)  ;
extern __gid_t getegid  (void)  ;

 


extern int __getgroups  (int __size, __gid_t __list[])  ;
extern int getgroups  (int __size, __gid_t __list[])  ;

 



extern int __setuid  (__uid_t __uid)  ;
extern int setuid  (__uid_t __uid)  ;


 

extern int __setreuid  (__uid_t __ruid, __uid_t __euid)  ;
extern int setreuid  (__uid_t __ruid, __uid_t __euid)  ;

 
extern int seteuid  (__uid_t __uid)  ;


 



extern int __setgid  (__gid_t __gid)  ;
extern int setgid  (__gid_t __gid)  ;


 

extern int __setregid  (__gid_t __rgid, __gid_t __egid)  ;
extern int setregid  (__gid_t __rgid, __gid_t __egid)  ;

 
extern int setegid  (__uid_t __uid)  ;


 
extern int __setfsuid  (__uid_t __uid)  ;
extern int setfsuid  (__uid_t __uid)  ;

 
extern int __setfsgid  (__gid_t __gid)  ;
extern int setfsgid  (__gid_t __gid)  ;


 


extern __pid_t __fork  (void)  ;
extern __pid_t fork  (void)  ;


 



extern __pid_t __vfork  (void)  ;
extern __pid_t vfork  (void)  ;



 
extern char *cuserid  (char * __buf)  ;

 
extern char *ctermid  (char *__buf)  ;

 

extern char *ttyname  (int __fd)  ;

 

extern int __isatty  (int __fd)  ;
extern int isatty  (int __fd)  ;


 
extern int __link  (__const char *__from, __const char *__to)  ;
extern int link  (__const char *__from, __const char *__to)  ;


 
extern int __symlink  (__const char *__from, __const char *__to)  ;
extern int symlink  (__const char *__from, __const char *__to)  ;

 


extern int __readlink  (__const char *__path, char *__buf, size_t __len)  ;
extern int readlink  (__const char *__path, char *__buf, size_t __len)  ;



 
extern int __unlink  (__const char *__name)  ;
extern int unlink  (__const char *__name)  ;

 
extern int __rmdir  (__const char *__path)  ;
extern int rmdir  (__const char *__path)  ;


 
extern __pid_t tcgetpgrp  (int __fd)  ;

 
extern int tcsetpgrp  (int __fd, __pid_t __pgrp_id)  ;


 
extern char *getlogin  (void)  ;


 
extern int setlogin  (__const char *__name)  ;



 
























extern int getopt  (int __argc, char *__const * __argv,
			__const char *__opts)  ;
extern int opterr;
extern int optind;
extern int optopt;
extern char *optarg;





 


extern int __gethostname  (char *__name, size_t __len)  ;
extern int gethostname  (char *__name, size_t __len)  ;

 

extern int sethostname  (__const char *__name, size_t __len)  ;

 
extern long int gethostid  (void)  ;

 

extern int sethostid  (long int __id)  ;


 

extern size_t __getpagesize  (void)  ;
extern size_t getpagesize  (void)  ;


 

extern int __getdtablesize  (void)  ;
extern int getdtablesize  (void)  ;


 
extern int fsync  (int __fd)  ;

 
extern int sync  (void)  ;


 


extern int vhangup  (void)  ;


 


extern int acct  (__const char *__name)  ;

 

extern int chroot  (__const char *__path)  ;

 

extern int swapon  (__const char *__path)  ;

 
extern char *getusershell  (void)  ;
extern void endusershell  (void)  ;  
extern void setusershell  (void)  ;  

 

extern char *getpass  (__const char *__prompt)  ;



# 618 "/usr/include/libc/unistd.h" 3




 


extern int	__brk  (void* __end_data_segment)  ;
extern int	brk  (void* __end_data_segment)  ;
extern void*	__sbrk  (ptrdiff_t __increment)  ;
extern void*	sbrk  (ptrdiff_t __increment)  ;

extern char*	crypt  (__const char *__key, __const char *__salt)  ;
extern void	encrypt  (char __block[64], int __edflag)  ;
extern void	setkey  (__const char *__key)  ;

extern int	ftruncate  (int __fildes, size_t __length)  ;
extern int	truncate  (__const char *__path, size_t __length)  ;

extern int	ioperm   (unsigned long __from,
			unsigned long __num, int __turn_on)  ;
extern int	iopl  (int __level)  ;

extern char*	mktemp  (char *__template)  ;
extern int	mkstemp  (char *__template)  ;

extern int	nice  (int __val)  ;

extern int	profil  (char *__buf, int __bufsiz, int __offset,
			int __scale)  ;

extern void	usleep  (unsigned long __usec)  ;



extern int	_xustat  (int __ver, dev_t __dev, struct ustat* __ubuf)  ;
static __inline__ int
ustat (dev_t __dev, struct ustat* __ubuf)
{
  return _xustat (1 , __dev, __ubuf);
}

extern int	idle  (void)  ;
extern int	reboot  (int __magic, int __magic_too,
			int __flag)  ;

extern int	swapoff  (__const char * __specialfile)  ;

extern int	uselib  (__const char *__filename)  ;

extern int	getdomainname  (char *__name, size_t __len)  ;
extern int	setdomainname  (__const char *__name, size_t __len)  ;
extern char*	realpath  (__const char *__path,
			char __resolved_path [])  ;












 


# 125 "../pbmplus.h" 2

 






















 








# 1 "/usr/include/libc/stdlib.h" 1 3
 

















 



 
# 419 "/usr/include/libc/stdlib.h" 3

# 158 "../pbmplus.h" 2





 
 
 

 







 
 

 



 

 




 




 




 




 

 



 


















 









 

void pm_init  ( int* argcP, char* argv[] )  ;

 

char** pm_allocarray  ( int cols, int rows, int size )  ;
char* pm_allocrow  ( int cols, int size )  ;
void pm_freearray  ( char** its, int rows )  ;
void pm_freerow  ( char* itrow )  ;


 

int pm_keymatch  ( char* str, char* keyword, int minchars )  ;


 

int pm_maxvaltobits  ( int maxval )  ;
int pm_bitstomaxval  ( int bits )  ;


 

void pm_message  ( char*, ... )  ;
void pm_error  ( char*, ... )  ;			 
void pm_perror  ( char* reason )  ;			 
void pm_usage  ( char* usage )  ;			 


 

FILE* pm_openr  ( char* name )  ;
FILE* pm_openw  ( char* name )  ;
void pm_close  ( FILE* f )  ;


 

int pm_readbigshort  ( FILE* in, short* sP )  ;
int pm_writebigshort  ( FILE* out, short s )  ;
int pm_readbiglong  ( FILE* in, long* lP )  ;
int pm_writebiglong  ( FILE* out, long l )  ;
int pm_readlittleshort  ( FILE* in, short* sP )  ;
int pm_writelittleshort  ( FILE* out, short s )  ;
int pm_readlittlelong  ( FILE* in, long* lP )  ;
int pm_writelittlelong  ( FILE* out, long l )  ;

 


# 1 "../shhopt/shhopt.h" 1
 







 
typedef enum {
    OPT_END,                
    OPT_FLAG,               
    OPT_STRING,             
    OPT_INT,                
    OPT_UINT,               
    OPT_LONG,               
    OPT_ULONG               
} optArgType;

 


typedef struct {
    char       shortName;   
    char       *longName;   
    optArgType type;        
    void       *arg;        

    int        flags;       
} optStruct;


void optSetFatalFunc(void (*f)(const char *, ...));
void optParseOptions(int *argc, char *argv[],
		     optStruct opt[], int allowNegNum);






# 291 "../pbmplus.h" 2


void pm_optParseOptions(int *argc, char *argv[],
                        optStruct opt[], int allowNegNum);
 



 








       










 










# 7 "pbm.h" 2


typedef unsigned char bit;




 









 




 

void pbm_init  ( int* argcP, char* argv[] )  ;






bit** pbm_readpbm  ( FILE* file, int* colsP, int* rowsP )  ;
void pbm_readpbminit  ( FILE* file, int* colsP, int* rowsP, int* formatP )  ;
void pbm_readpbmrow  ( FILE* file, bit* bitrow, int cols, int format )  ;
char* pm_read_unknown_size  ( FILE* file, long* buf )  ;

void pbm_writepbm  ( FILE* file, bit** bits, int cols, int rows, int forceplain )  ;
void pbm_writepbminit  ( FILE* file, int cols, int rows, int forceplain )  ;
void pbm_writepbmrow  ( FILE* file, bit* bitrow, int cols, int forceplain )  ;


# 4 "pbmpage.c" 2


 

 




 




int Width;       
int Height;
int Pwidth;      
char *bitmap;

static
int getpixel(int x,int y)
{
  int charidx=y*Pwidth+x/8;
  char bitmask=128>>(x%8);

  if(x<0 || x>=Width) return 0;
  if(y<0 || y>=Height) return 0;

  return (bitmap[charidx] & bitmask) ? 1 : 0;
}

static
void setpixel(int x,int y,int c)
{
  int charidx=y*Pwidth+x/8;
  char bitmask=128>>(x%8);

  if(x<0 || x>=Width) return;
  if(y<0 || y>=Height) return;

  if(c)
    bitmap[charidx] |= bitmask;
  else
    bitmap[charidx] &= ~bitmask;
}

static
void setplus(int x,int y,int s)
{
  int i;

  for(i=0; i<s; i++)
  {
    setpixel(x+i,y,1);
    setpixel(x-i,y,1);
    setpixel(x,y+i,1);
    setpixel(x,y-i,1);
  }
}

void setx(int x,int y,int s)
{
  int i;

  for(i=0; i<s; i++)
  {
    setpixel(x+i,y+i,1);
    setpixel(x-i,y+i,1);
    setpixel(x+i,y-i,1);
    setpixel(x-i,y-i,1);
  }
}

static
void setblock(int x,int y,int s)
{
  int i,j;

  for(i=0; i<s; i++)
    for(j=0; j<s; j++)
      setpixel(x+i,y+j,1);
}

static
void setchar(int x,int y,char c)
{
  int xo,yo;
  static char charmap[10][5]= { { 0x3e, 0x41, 0x41, 0x41, 0x3e },
				{ 0x00, 0x42, 0x7f, 0x40, 0x00 },
				{ 0x42, 0x61, 0x51, 0x49, 0x46 },
				{ 0x22, 0x41, 0x49, 0x49, 0x36 },
				{ 0x18, 0x14, 0x12, 0x7f, 0x10 },
				{ 0x27, 0x45, 0x45, 0x45, 0x39 },
				{ 0x3e, 0x49, 0x49, 0x49, 0x32 },
				{ 0x01, 0x01, 0x61, 0x19, 0x07 },
				{ 0x36, 0x49, 0x49, 0x49, 0x36 },
				{ 0x26, 0x49, 0x49, 0x49, 0x3e } };

  if(c<='9' && c>='0')
    for(xo=0; xo<5; xo++)
      for(yo=0; yo<8; yo++)
	if((charmap[c-'0'][xo]>>yo)&1)
	  setblock(x+xo*3,y+yo*3,3);
}

static
void setstring(int x,int y,char* s)
{
  char* p;
  int xo;

  for(xo=0, p=s; *p; xo+=21, p++)
    setchar(x+xo,y,*p);
}

void setCG(int x,int y)
{
  int xo,yo,zo;

  for(xo=0; xo<=50; xo++)
  {
    yo=sqrt(50.0*50.0-xo*xo);
    setpixel(x+xo,y+yo,1);
    setpixel(x+yo,y+xo,1);
    setpixel(x-1-xo,y-1-yo,1);
    setpixel(x-1-yo,y-1-xo,1);
    setpixel(x+xo,y-1-yo,1);
    setpixel(x-1-xo,y+yo,1);
    for(zo=0; zo<yo; zo++)
    {
      setpixel(x+xo,y-1-zo,1);
      setpixel(x-1-xo,y+zo,1);
    }
  }
}


static void
output_pbm(FILE *file, const int Width, const int Height, 
           const char bitmap[]) {
 


    const int forceplain = 0;
    bit *pbmrow;
    int row;
    int bitmap_cursor;
    
    pbm_writepbminit(file, Width, Height, forceplain);
  
     


    pbmrow = ((bit*) pm_allocrow(  ((Width+7)/8)*8 , sizeof(bit) )) ;
    
    bitmap_cursor = 0;
    for (row = 0; row < Height; row++) {
        int col;
        for (col = 0; col < Width;) {
             
            pbmrow[col++] = bitmap[bitmap_cursor] & (1<<7);
            pbmrow[col++] = bitmap[bitmap_cursor] & (1<<6);
            pbmrow[col++] = bitmap[bitmap_cursor] & (1<<5);
            pbmrow[col++] = bitmap[bitmap_cursor] & (1<<4);
            pbmrow[col++] = bitmap[bitmap_cursor] & (1<<3);
            pbmrow[col++] = bitmap[bitmap_cursor] & (1<<2);
            pbmrow[col++] = bitmap[bitmap_cursor] & (1<<1);
            pbmrow[col++] = bitmap[bitmap_cursor] & (1<<0);
                
            bitmap_cursor++;
        }
        pbm_writepbmrow(file, pbmrow, Width, forceplain); 
    }
    pm_freerow( (char*)  pbmrow  ) ;
    pm_close(file);
}


int main(int argc,char** argv)
{
  int TP=1;
  int x,y;
  char buf[128];
  char *progname = *argv;

  pbm_init(&argc, argv);

  Width = (5100) ;
  Height = (6600) ;
  if(argc>1 && strcmp(argv[1], "-a4")==0)
  {
    Width = (4960) ;
    Height = (7016) ;
    argc--;
    argv++;
  }
  Pwidth = (Width+7)/8;
  bitmap = (char *)malloc(Pwidth*Height);

  if(argc>1)
    TP=atoi(argv[1]);

  switch(TP)
  {
  case 1:
    for(x=0; x<Width; x+=100)
      for(y=0; y<Height; y+=100)
	setplus(x,y,4);
    for(x=0; x<Width; x+=100)
    {
      sprintf(buf,"%d",x);
      setstring(x+3,(Height/200)*100+3,buf);
    }
    for(y=0; y<Height; y+=100)
    {
      sprintf(buf,"%d",y);
      setstring((Width/200)*100+3,y+3,buf);
    }
    for(x=0; x<Width; x+=10)
      for(y=0; y<Height; y+=100)
	setplus(x,y,((x%100)==50) ? 2 : 1);
    for(x=0; x<Width; x+=100)
      for(y=0; y<Height; y+=10)
	setplus(x,y,((y%100)==50) ? 2 : 1);
    setCG(Width/2,Height/2);
    break;
  case 2:
    for(y=0; y<300; y++)
      setpixel(Width/2,Height/2-y,1);
    break;
  case 3:
    for(y=0; y<300; y++)
    {
      setpixel(y,y,1);
      setpixel(Width-1-y,Height-1-y,1);
    }
    break;
  default:
    fprintf(((_IO_FILE*)(&_IO_stderr_))  ,"%s: unknown test pattern (%d)\n",progname,TP);
    return 1;
  }

  output_pbm(((_IO_FILE*)(&_IO_stdout_))  , Width, Height, bitmap);

  return 0;
}
