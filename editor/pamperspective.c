/*
    pamperspective -- a reverse scanline renderer

    Copyright (C) 2004 by Mark Weyer

    This program is free software; you can redistribute it and/or modify
    it under the terms of the GNU General Public License as published by
    the Free Software Foundation; either version 2 of the License, or
    (at your option) any later version.

    This program is distributed in the hope that it will be useful,
    but WITHOUT ANY WARRANTY; without even the implied warranty of
    MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
    GNU General Public License for more details.

    You should have received a copy of the GNU General Public License
    along with this program; if not, write to the Free Software
    Foundation, Inc., 59 Temple Place, Suite 330, Boston, MA  02111-1307  USA
*/

#include "pam.h"
#include "shhopt.h"
#include "mallocvar.h"

#include <math.h>
#include <string.h>


typedef double number;

/* There was no reason for exactly this value of eps.
   For compatibility it should only be decreased in future versions.
*/

#define eps 0.0001

/* Multiple choice types for the command line */

typedef enum {image, pixel_u} unit;
const char *const unit_text[3] = {"image", "pixel", NULL};

typedef enum {lattice, pixel_s} coord_system;
const char *const system_text[3] = {"lattice", "pixel", NULL};

typedef enum {nearest, linear} interpolation;
const char *const interpolation_text[3] = {"nearest", "linear", NULL};

typedef enum {free_, fixed} proportion;
const char *const proportion_text[3] = {"free", "fixed", NULL};

/* All command line options that have float (actually number) values.
   We use our own parsing technique for these, to handle width/height
   ratios like 4/3
*/

#define num_float_options 10
const char *const float_option_name[num_float_options][3] = {
  {"upper left x", "upper_left_x", "ulx"},
  {"upper left y", "upper_left_y", "uly"},
  {"upper right x", "upper_right_x", "urx"},
  {"upper right y", "upper_right_y", "ury"},
  {"lower left x", "lower_left_x", "llx"},
  {"lower left y", "lower_left_y", "lly"},
  {"lower right x", "lower_right_x", "lrx"},
  {"lower right y", "lower_right_y", "lry"},
  {NULL, "detail", NULL},
  {NULL, "ratio", NULL}
};

/* All command line options that have multiple choice values. */

#define num_enum_options 5
const char *const enum_option_name[num_enum_options] = {
  "input_system", "output_system", "input_unit", "interpolation", "proportion"
};
const char *const *const enum_option_type[num_enum_options] = {
  system_text, system_text, unit_text, interpolation_text, proportion_text
};

/*  The collection of command line options */

typedef struct {

  /* float options */

  number floats[num_float_options];

  /* enum options */

  int enums[num_enum_options];

  /* flags */

  unsigned int width_spec, height_spec;

  /* Other stuff */

  int width, height;
  const char* infilename;

} option;

/* The collection of properties that correspond to the four specified
   vertices 
*/

typedef struct {

  /* 2d (image) coordinates of the 4 vertices */

  number xi_ul, yi_ul,  xi_ur, yi_ur,  xi_ll, yi_ll,  xi_lr, yi_lr;

  /* 3d (world) coordinates of the 4 vertices */

  number xw_ul, yw_ul, zw_ul,  xw_ur, yw_ur, zw_ur,
         xw_ll, yw_ll, zw_ll,  xw_lr, yw_lr, zw_lr;

  /* Originally I planned to include the possibility to move the
     centre of projection, that is the pixel the camera "looks at".  It
     turned out, maybe surprisingly, that this does not have any
     effect. So now this centre is moved to (0,0).
     
     Another original plan was to correct the output parameters
     depending on the lengths of the paralellograms sides or its
     angles.  This is, however, not possible without knowing something
     like the camera angle or focal length (in pixels).
  */
  
  /* The coefficients for the map from output to world coordinates.

     The actual mapping is
     u,v -> (ax+bx*u+cx*v, ay+by*u+cy*v, az+bz*u+cz*v)
  */     
  number ax,bx,cx, ay,by,cy, az,bz,cz;

} world_data;


/*
  Internal infile buffer

  This is a cyclic in random access out buffer, just large enough
  to store all input lines that are still in use.
*/

typedef struct {

  int num_rows, last_physical, last_logical;
  tuple** rows;
  const struct pam* inpam;

} buffer;



/*
  The following is like MALLOCARRAY_NOFAIL,
  but it issues an error message instead of aborting.
*/

#define MALLOCARRAY_SAFE(handle,length) \
{ \
  MALLOCARRAY(handle,length); \
  if (handle==NULL) \
    pm_error ("Out of memory."); \
}



static void set_command_line_defaults (option *const options)
{
  options->infilename = "-";
  options->enums[0] = lattice;          /* --input_system   */
  options->enums[1] = lattice;          /* --output_system  */
  options->enums[2] = pixel_u;          /* --input_unit     */
  options->enums[3] = nearest;          /* --interpolation  */
  options->enums[4] = free_;            /* --proportion     */
  options->floats[8] = 1.0;             /* --detail         */
  options->floats[9] = 1.0;             /* --ratio          */
}



static int parse_enum (const char *const text,
                       const char *const *const tokens, const char *const name)
/*----------------------------------------------------------------------------
  Parse an argument given to a multiple choice command line option
-----------------------------------------------------------------------------*/
{
  bool found;
  const char *const * cur_token;
  char* tokenlist;
  int tokenlistlen;
  int value;
  int num_spaces;
  int i;

  /* We find out, whether ^text occurs in ^tokens */

  found = FALSE;
  value = 0;
  while (tokens[value] && !found) {
    if (strcmp (text, tokens[value]))
      value++;
    else
      found = TRUE;
  };

  /* otherwise issue an error */

  if (!found) {
    /* For the error message we want to list the allowed tokens.
       First we have to determine, how much memory we need for that.
    */
    num_spaces = 2;

    tokenlistlen = 0;
    cur_token = tokens;
    while (*cur_token) {
      tokenlistlen += (strlen(*cur_token) + num_spaces);
      cur_token++;
    };
    /* Then we create that list */
    MALLOCARRAY_SAFE(tokenlist, tokenlistlen);
    *tokenlist = 0;
    cur_token = tokens;
    while (*cur_token) {
      for (i=0; i<num_spaces; i++)
    strcat (tokenlist, " ");
      strcat (tokenlist, *cur_token);
      cur_token++;
    };
    /* Finally we issue the error */
    pm_error ("'%s' is not a valid value for --%s.  "
              "Valid values are:  %s", text, name, tokenlist);
    /* pm_error() aborts the program, so there is no memory freeing here. */
  };

  /* If all went well, we return the value associated with the token,
     which happens to be the index where we found the token
  */
  return value;
}



static number parse_float (char *const text)
/*----------------------------------------------------------------------------
  Parse an argument given to a float command line option.  We cannot
  just call strtod, because we want to support fractions like "5/3"
-----------------------------------------------------------------------------*/
{
  bool error;
  char* end;
  char* denstart;
  number num,den;

  error = FALSE;
  num = strtod (text, &end);    /* try strtod anyway */
  switch (*end) {
  case 0:           /* It is a plain number */
    break;
  case '/':         /* It might be a fraction */
    /* (Try to) parse the numerator */
    *end = 0;
    num = strtod (text, &end);
    error = (*end) != 0;
    if (!error) {
      /* Undo the above change */
      *end = '/';
      /* (Try to) parse the denominator */
      denstart = end+1;
      den = strtod (denstart, &end);
      error = (abs(den)<eps) || ((*end) != 0);
      if (!error)
    num /= den;
    };
    break;
  default:          /* It is no number format we support */
    error = TRUE;
  };
  if (error)
    pm_error ("Invalid number format: %s", text);

  return num;
}



static void parse_command_line (int argc, char* argv[], option *const options)
{
  char* float_text[num_float_options];
  unsigned int float_spec[num_float_options];
  char* enum_text[num_enum_options];
  unsigned int enum_spec[num_enum_options];
  int i,j;
  optStruct3 opt;
  unsigned int option_def_index;
  optEntry* option_def;

  /* Let shhopt try its best */

  option_def_index = 0;
  MALLOCARRAY_SAFE(option_def, (2*num_float_options + num_enum_options + 2));
  for (i=0; i<num_float_options; i++)
    for (j=1; j<3; j++)
      if (float_option_name[i][j])
        OPTENT3(0, float_option_name[i][j], OPT_STRING,
                &(float_text[i]), &(float_spec[i]), 0);
  for (i=0; i<num_enum_options; i++)
    OPTENT3(0, enum_option_name[i], OPT_STRING,
            &(enum_text[i]), &(enum_spec[i]), 0);
  OPTENT3(0, "width", OPT_INT, &(options->width), &(options->width_spec), 0);
  OPTENT3(0, "height", OPT_INT, &(options->height), &(options->height_spec),
          0);
  opt.opt_table = option_def;
  opt.short_allowed = FALSE;
  opt.allowNegNum = TRUE;
  optParseOptions3 (&argc, argv, opt, sizeof(opt), 0);

  /* The non-option arguments are optionally all eight coordinates
     and optionally the input filename
  */

  switch (argc) {
  case 2:
    options->infilename = argv[1];
  case 1:
    for (i=0; i<8; i++)
      if (!float_spec[i])
        pm_error ("The %s-coordinate was not specified",
                  float_option_name[i][0]);
    break;
  case 10:
    options->infilename = argv[9];
  case 9:
    for (i=0; i<8; i++) {
      float_text[i] = argv[i+1];
      float_spec[i] = 1;
    };
    break;
  default: pm_error ("Wrong (number of) command line arguments");
  };

  /* Parse float options -- shhopt retrieved them as strings */

  for (i=0; i<num_float_options; i++)
    if (float_spec[i])
      options->floats[i] = parse_float (float_text[i]);

  /* Parse enum options -- shhopt retrieved them as strings */

  for (i=0; i<num_enum_options; i++)
    if (enum_spec[i])
      options->enums[i] = parse_enum (enum_text[i],enum_option_type[i],
                      enum_option_name[i]);

  /* Clean up */

  free(option_def);
}



static void init_world (const option *const options,
                        const struct pam *const inpam, world_data *const world)
{
  /* constructs xi_ul,...,yi_lr

     Internally we use a pixel coordinate system with pixel units
  */

  number mult_x, mult_y, add_after;
  int add_before;

  switch (options->enums[0]) {  /* --input_system */
  case lattice:
    add_after = -0.5;
    add_before = 0;
    break;
  case pixel_s:
    add_after = 0.0;
    add_before = -1;
    break;
  };
  switch (options->enums[2]) {  /* --input_unit */
  case image:
    mult_x = (number)((inpam->width) + add_before);
    mult_y = (number)((inpam->height) + add_before);
    break;
  case pixel_u:
    mult_x = 1.0;
    mult_y = 1.0;
    break;
  };

  world->xi_ul = ((number) options->floats[0]) * mult_x + add_after;
  world->yi_ul = ((number) options->floats[1]) * mult_y + add_after;
  world->xi_ur = ((number) options->floats[2]) * mult_x + add_after;
  world->yi_ur = ((number) options->floats[3]) * mult_y + add_after;
  world->xi_ll = ((number) options->floats[4]) * mult_x + add_after;
  world->yi_ll = ((number) options->floats[5]) * mult_y + add_after;
  world->xi_lr = ((number) options->floats[6]) * mult_x + add_after;
  world->yi_lr = ((number) options->floats[7]) * mult_y + add_after;
}



static void determine_world_parallelogram (world_data *const world)
/*----------------------------------------------------------------------------
  constructs xw_ul,...,zw_lr from xi_ul,...,yi_lr
     
  Actually this is a solution of a linear equation system.
  
  We first solve 4 variables (the 4 z-coordinates) against 4
  equations: Each z-coordinate determines the corresponding x- and
  y-coordinates in a linear fashion, where the coefficients are taken
  from the image coordinates. This corresponds to the fact that a
  point of an image determines a line in the world.
  
  3 equations state that the 4 points form a parallelogram.  The 4th
  equation is for normalization and states, that the centre of the
  parallelogram has a z-coordinate of 1.
-----------------------------------------------------------------------------*/
{
  number dx1,dx2,dx3,dx4,dx5, dy1,dy2,dy3,dy4,dy5;
  number det;

  dx1 = world->xi_lr - world->xi_ul;  /* d1 is the image diagonal ul -> lr */
  dy1 = world->yi_lr - world->yi_ul;
  dx2 = world->xi_ur - world->xi_ll;  /* d2 is the image diagonal ll -> ur */
  dy2 = world->yi_ur - world->yi_ll;
  dx3 = world->xi_ur - world->xi_ul;  /* d3 is the image side ul -> ur */
  dy3 = world->yi_ur - world->yi_ul;
  dx4 = world->xi_ul - world->xi_ll;  /* d4 is the image side ll -> ul */
  dy4 = world->yi_ul - world->yi_ll;
  dx5 = world->xi_ur - world->xi_lr;  /* d5 is the image side lr -> ur */
  dy5 = world->yi_ur - world->yi_lr;

  det = dx2*dy1 - dx1*dy2;

  /* A determinant of 0 is really bad: It means that that diagonals in the
     image are parallel (or of zero length)
  */

  if ((-eps<det) && (det<eps))
    pm_error ("The specified vertices are degenerated.  "
              "Maybe they were given in the wrong order?");

  world->zw_ul = 2.0*(dx5*dy2-dx2*dy5)/det;
  world->zw_ur = 2.0*(dx4*dy1-dx1*dy4)/det;
  world->zw_ll = 2.0*(dx3*dy1-dx1*dy3)/det;
  world->zw_lr = 2.0*(dx2*dy3-dx3*dy2)/det;

  /* A zero or negative value for some z means that three of the points
     lie on a line in the image or that the four points do not define
     a convex shape.  We have to forbid this in order to prevent divisions
     by zero later on
  */

  if ((world->zw_ul<eps) || (world->zw_ur<eps)
      || (world->zw_ll<eps) || (world->zw_lr<eps))
    pm_error ("The specified vertices are degenerated.  "
              "Maybe they were given in the wrong order?");

  world->xw_ul = world->xi_ul * world->zw_ul;
  world->yw_ul = world->yi_ul * world->zw_ul;
  world->xw_ur = world->xi_ur * world->zw_ur;
  world->yw_ur = world->yi_ur * world->zw_ur;
  world->xw_ll = world->xi_ll * world->zw_ll;
  world->yw_ll = world->yi_ll * world->zw_ll;
  world->xw_lr = world->xi_lr * world->zw_lr;
  world->yw_lr = world->yi_lr * world->zw_lr;
}



static int max_i (int const a, int const b)
{
  return (a<b) ? b : a;
}

static int diff (int const a, int const b)
{
  return max_i (b-a, a-b);
}

static int min_i (int const a, int const b)
{
  return (a<b ? a : b);
}

static number max_n (number const a, number const b)
{
  return (a<b) ? b : a;
}



static number norm_vector (number const x1, number const y1, number const z1,
                           number const x2, number const y2, number const z2)
/*----------------------------------------------------------------------------
  Two 3D vertices p1 and p2 are given by their coordinates.
  A linear movement from p1 to p2, parameterized by the interval [0,1],
  is projected to the input image. The function returns the norm of
  the derivative of this overall movement at time 0, that is at p1.
  The norm uses the max metric.
-----------------------------------------------------------------------------*/
{
  number dx,dy;

  dx = (x2-x1)/z1 - (z2-z1)*x1/(z1*z1);
  dy = (y2-y1)/z1 - (z2-z1)*y1/(z1*z1);

  return max_n(abs(dx),abs(dy));
}



static number norm_side (number const x1, number const y1, number const z1,
                         number const x2, number const y2, number const z2)
/*----------------------------------------------------------------------------
  This is similar to norm_vector. But now the norm of the derivative
  is computed at both endpoints of the movement and the maximum is
  returned.
  
  Why do we do this? The return value n is in fact the maximum of the
  norm of the derivative ALONG the movement. So we know that if we
  divide the movement into at least n steps, we will encounter every
  x- and every y-coordinate of the input image between the two points.
  This is our notion of losslessness with --detail=1.
-----------------------------------------------------------------------------*/
{
  return max_n(norm_vector(x1,y1,z1,x2,y2,z2),
               norm_vector(x2,y2,z2,x1,y1,z1));
}



static void determine_output_width_and_height (const world_data *const world,
                                               option *const options)
{
  number du,dv;
  int xsteps,ysteps,width,height;

  /* Determine the number of steps for losslessness */

  du = max_n(norm_side(world->xw_ul, world->yw_ul, world->zw_ul,
                       world->xw_ur, world->yw_ur, world->zw_ur),
             norm_side(world->xw_ll, world->yw_ll, world->zw_ll,
                       world->xw_lr, world->yw_lr, world->zw_lr));
  dv = max_n(norm_side(world->xw_ul, world->yw_ul, world->zw_ul,
                       world->xw_ll, world->yw_ll, world->zw_ll),
             norm_side(world->xw_ur, world->yw_ur, world->zw_ur,
                       world->xw_lr, world->yw_lr, world->zw_lr));
  xsteps = ceil(du*options->floats[8]);  /* option->floats[8] is --detail */
  ysteps = ceil(dv*options->floats[8]);

  /* Turn the numbers of steps into width and height */

  switch (options->enums[1]) {  /* --output_system */
  case lattice:
    width = xsteps;
    height = ysteps;
    break;
  case pixel_s:
    width = xsteps+1;
    height = ysteps+1;
    break;
  };

  /* Correct the proportion of width and height by increasing one of them */

  switch (options->enums[4]) {  /* --proportion */
  case free_:   /* no correction at all */
    break;
  case fixed:   /* correction now */
    /* options->floats[9] is --ratio */
    width = max_i(floor(0.5 + ((number)height) * options->floats[9]),
                  width);
    height = max_i(floor(0.5 + ((number)width) / options->floats[9]),
                   height);
    break;
  };

  /* Override anything we have by the specified width and height */

  if (!(options->width_spec))
    options->width=width;
  if (!(options->height_spec))
    options->height=height;
}



static void determine_coefficients_lattice (world_data *const world,
                                            const option *const options)
/*----------------------------------------------------------------------------
  Constructs ax,...,cz from xw_ul,...,zw_lr
     
  The calculations assume lattice coordinates, that is the point ul
  corresponds to the upper left corner of the pixel (0,0) and the
  point lr corresponds to the lower left corner of the pixel
  (width-1,height-1)
-----------------------------------------------------------------------------*/
{
  number width,height;

  width = (number) options->width;
  height = (number) options->height;

  world->bx = (world->xw_ur - world->xw_ul)/width;
  world->cx = (world->xw_ll - world->xw_ul)/height;
  world->by = (world->yw_ur - world->yw_ul)/width;
  world->cy = (world->yw_ll - world->yw_ul)/height;
  world->bz = (world->zw_ur - world->zw_ul)/width;
  world->cz = (world->zw_ll - world->zw_ul)/height;

  world->ax = world->xw_ul + world->bx/2.0 + world->cx/2.0;
  world->ay = world->yw_ul + world->by/2.0 + world->cy/2.0;
  world->az = world->zw_ul + world->bz/2.0 + world->cz/2.0;
}



static void determine_coefficients_pixel (world_data *const world,
                                          const option *const options)
/*----------------------------------------------------------------------------
  Constructs ax,...,cz from xw_ul,...,zw_lr
     
  The calculations assume pixel coordinates, that is the point ul
  corresponds to the centre of the pixel (0,0) and the point lr
  corresponds to the centre of the pixel (width-1,height-1)
-----------------------------------------------------------------------------*/
{
  number width,height;

  if (options->width == 1)
    pm_error ("You specified 'pixel' as output coordinate model "
              "and a width of 1.  These things don't mix.");
  if (options->height == 1)
    pm_error ("You specified 'pixel' as output coordinate model "
              "and a height of 1.  These things don't mix.");

  width = (number) (options->width-1);
  height = (number) (options->height-1);

  world->bx = (world->xw_ur - world->xw_ul)/width;
  world->cx = (world->xw_ll - world->xw_ul)/height;
  world->by = (world->yw_ur - world->yw_ul)/width;
  world->cy = (world->yw_ll - world->yw_ul)/height;
  world->bz = (world->zw_ur - world->zw_ul)/width;
  world->cz = (world->zw_ll - world->zw_ul)/height;

  world->ax = world->xw_ul;
  world->ay = world->yw_ul;
  world->az = world->zw_ul;
}



static void outpixel_to_inpixel (int const xo, int const yo, 
                                 number* const xi, number* const yi,
                                 const world_data *const world)
{
  number xof,yof,xw,yw,zw;

  xof = (number) xo;
  yof = (number) yo;
  xw = world->ax + world->bx*xof + world->cx*yof;
  yw = world->ay + world->by*xof + world->cy*yof;
  zw = world->az + world->bz*xof + world->cz*yof;
  *xi = xw/zw;
  *yi = yw/zw;
}

static int outpixel_to_iny (int xo, int yo, const world_data *const world)
{
  number xi,yi;

  outpixel_to_inpixel (xo,yo,&xi,&yi,world);

  return (int) yi;
}

static int clean_y (int const y,  const struct pam *const outpam)
{
  return MIN(MAX(0, y), outpam->height);
}

static void init_buffer (buffer *const b, const world_data *const world,
                         const option *const options,
                         const struct pam *const inpam,
                         const struct pam *const outpam)
{
  int yul, yur, yll, ylr, y_min;
  int i, num_rows;

  yul = outpixel_to_iny (0,0,world);
  yur = outpixel_to_iny (0,outpam->height-1,world);
  yll = outpixel_to_iny (outpam->width-1,0,world);
  ylr = outpixel_to_iny (outpam->width-1,outpam->height-1,world);

  y_min = min_i (min_i(yul,yur), min_i(yll,ylr));
  num_rows = max_i (max_i (diff (yul, yur),
                           diff (yll, ylr)),
                    max_i (diff (clean_y(yul,outpam), clean_y(y_min,outpam)),
                           diff (clean_y(yur,outpam), clean_y(y_min,outpam))))
    + 2;
  switch (options->enums[3]) {  /* --interpolation */
  case nearest:
    break;
  case linear:
    num_rows += 1;
    break;
  };
  if (num_rows > inpam->height)
    num_rows = inpam->height;

  b->num_rows = num_rows;
  MALLOCARRAY_SAFE (b->rows, num_rows);
  for (i=0; i<num_rows; i++) {
    b->rows[i] = pnm_allocpamrow (inpam);
    pnm_readpamrow (inpam, b->rows[i]);
  };
  b->last_physical = num_rows-1;
  b->last_logical = num_rows-1;
  b->inpam = inpam;
}

static tuple* read_buffer (buffer *const b, int const logical_y)
{
  int y;

  while (logical_y > b->last_logical) {
    b->last_physical++;
    if (b->last_physical == b->num_rows)
      b->last_physical = 0;
    pnm_readpamrow (b->inpam, b->rows[b->last_physical]);
    b->last_logical++;
  }

  y = logical_y - b->last_logical + b->last_physical;
  if (y<0)
    y += b->num_rows;

  return b->rows[y];
}

static void free_buffer (buffer *const b)
{
  int i;

  for (i=0; i<b->num_rows; i++)
    pnm_freepamrow (b->rows[i]);
  free (b->rows);
}




/* The following variables are global for speed reasons.
   In this way they do not have to be passed to each call of the
   interpolation functions

   Think of this as Sch&ouml;nfinkeling (aka Currying).
*/

static tuple background;
static buffer* indata;
static int width,height,depth;

static void init_interpolation_global_vars (buffer* const inbuffer,
                                            const struct pam *const inpam,
                                            const struct pam *const outpam)
{
  pnm_createBlackTuple (outpam, &background);
  indata = inbuffer;
  width = inpam->width;
  height = inpam->height;
  depth = outpam->depth;
}



static void clean_interpolation_global_vars (void)
{
  free (background);
}



/* These functions perform the interpolation */

static tuple attempt_read (int const x, int const y)
{
  if ((x<0) || (x>=width) || (y<0) || (y>=width))
    return background;
  else
    return read_buffer(indata, y)[x];
}



static void take_nearest (tuple const dest, number const x, number const y)
{
  int xx,yy,entry;
  tuple p;

  xx = (int)floor(x+0.5);
  yy = (int)floor(y+0.5);
  p = attempt_read (xx, yy);
  for (entry=0; entry<depth; entry++) {
    dest[entry]=p[entry];
  }
}



static void linear_interpolation (tuple const dest, 
                                  number const x, number const y)
{
  int xx,yy,entry;
  number xf,yf,a,b,c,d;
  tuple p1,p2,p3,p4;

  xx = (int)floor(x);
  yy = (int)floor(y);
  xf = x-(number)xx;
  yf = y-(number)yy;
  p1 = attempt_read (xx, yy);
  p2 = attempt_read (xx+1, yy);
  p3 = attempt_read (xx, yy+1);
  p4 = attempt_read (xx+1, yy+1);
  a = (1.0-xf)*(1.0-yf);
  b = xf*(1.0-yf);
  c = (1.0-xf)*yf;
  d = xf*yf;
  for (entry=0; entry<depth; entry++) {
    dest[entry]=(sample) floor(
      a*((number) p1[entry]) +
      b*((number) p2[entry]) +
      c*((number) p3[entry]) +
      d*((number) p4[entry]) +
      0.5);
  }
}



int main (int argc, char* argv[])
{
  FILE* infp;
  struct pam inpam;
  buffer inbuffer;
  FILE* outfp;
  struct pam outpam;
  tuple* outrow;
  option options;
  world_data world;
  int row,col;
  number xi,yi;
  void (*interpolate) (tuple, number, number);

  /* The usual initializations */

  pnm_init (&argc, argv);
  set_command_line_defaults (&options);
  parse_command_line (argc, argv, &options);
  infp = pm_openr (options.infilename);
  pnm_readpaminit (infp, &inpam, sizeof (inpam));

  /* Our own initializations */

  init_world (&options, &inpam, &world);
  determine_world_parallelogram (&world);
  determine_output_width_and_height (&world, &options);
  switch (options.enums[1]) {   /* --output_system */
  case lattice:
    determine_coefficients_lattice (&world, &options);
    break;
  case pixel_s:
    determine_coefficients_pixel (&world, &options);
    break;
  };

  /* Initialize outpam */

  outfp = pm_openw ("-");
  outpam.size = sizeof (outpam);
  outpam.len = (char*)&(outpam.bytes_per_sample) - (char*)&outpam
    + sizeof (outpam.bytes_per_sample);
  outpam.file = outfp;
  outpam.format = inpam.format;
  outpam.plainformat = inpam.plainformat;
  outpam.height = options.height;
  outpam.width = options.width;
  outpam.depth = inpam.depth;
  outpam.maxval = inpam.maxval;
  outpam.bytes_per_sample = inpam.bytes_per_sample;
  pnm_writepaminit (&outpam);

  /* Initialize the actual calculation */

  init_buffer (&inbuffer, &world, &options, &inpam, &outpam);
  outrow = pnm_allocpamrow (&outpam);
  init_interpolation_global_vars (&inbuffer,&inpam,&outpam);
  switch (options.enums[3]) {   /* --interpolation */
  case nearest:
    interpolate = take_nearest;
    break;
  case linear:
    interpolate = linear_interpolation;
    break;
  };

  /* Perform the actual calculation */

  for (row=0; row<outpam.height; row++) {
    for (col=0; col<outpam.width; col++) {
      outpixel_to_inpixel (col,row,&xi,&yi,&world);
      interpolate(outrow[col],xi,yi);
    }
    pnm_writepamrow (&outpam, outrow);
  }

  /* Close everything down nicely */

  clean_interpolation_global_vars ();
  free_buffer (&inbuffer);
  pnm_freepamrow (outrow);
  pm_close (infp);
  pm_close (outfp);
  return 0;
}


