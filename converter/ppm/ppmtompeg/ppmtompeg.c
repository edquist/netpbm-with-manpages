/*===========================================================================*
 * main.c								     *
 *									     *
 *	Main procedure							     *
 *									     *
 * EXPORTED PROCEDURES:							     *
 *	main								     *
 *									     *
 *===========================================================================*/

/*
 * Copyright (c) 1995 The Regents of the University of California.
 * All rights reserved.
 *
 * Permission to use, copy, modify, and distribute this software and its
 * documentation for any purpose, without fee, and without written agreement is
 * hereby granted, provided that the above copyright notice and the following
 * two paragraphs appear in all copies of this software.
 *
 * IN NO EVENT SHALL THE UNIVERSITY OF CALIFORNIA BE LIABLE TO ANY PARTY FOR
 * DIRECT, INDIRECT, SPECIAL, INCIDENTAL, OR CONSEQUENTIAL DAMAGES ARISING OUT
 * OF THE USE OF THIS SOFTWARE AND ITS DOCUMENTATION, EVEN IF THE UNIVERSITY OF
 * CALIFORNIA HAS BEEN ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
 *
 * THE UNIVERSITY OF CALIFORNIA SPECIFICALLY DISCLAIMS ANY WARRANTIES,
 * INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES OF MERCHANTABILITY
 * AND FITNESS FOR A PARTICULAR PURPOSE.  THE SOFTWARE PROVIDED HEREUNDER IS
 * ON AN "AS IS" BASIS, AND THE UNIVERSITY OF CALIFORNIA HAS NO OBLIGATION TO
 * PROVIDE MAINTENANCE, SUPPORT, UPDATES, ENHANCEMENTS, OR MODIFICATIONS.
 */

/*==============*
 * HEADER FILES *
 *==============*/

#include <assert.h>
#include <sys/utsname.h>

#include "all.h"
#include "mtypes.h"
#include "mpeg.h"
#include "motion_search.h"
#include "prototypes.h"
#include "param.h"
#include "parallel.h"
#include "readframe.h"
#include "combine.h"
#include "frames.h"
#include "jpeg.h"
#include "specifics.h"
#include "opts.h"

#include "ppm.h"
#include "nstring.h"

#include <time.h>

int	main _ANSI_ARGS_((int argc, char **argv));

/*==================*
 * STATIC VARIABLES *
 *==================*/

static int	frameStart = -1;
static int	frameEnd;


/*==================*
 * GLOBAL VARIABLES *
 *==================*/

extern time_t IOtime;
int	whichGOP = -1;
boolean	childProcess = FALSE;
boolean	ioServer = FALSE;
boolean	outputServer = FALSE;
boolean	decodeServer = FALSE;
int	quietTime = 0;
boolean realQuiet = FALSE;
boolean	frameSummary = TRUE;
boolean debugSockets = FALSE;
boolean debugMachines = FALSE;
boolean showBitRatePerFrame = FALSE;
boolean	computeMVHist = FALSE;
int     baseFormat;
extern  boolean specificsOn;
extern  FrameSpecList *fsl;
boolean pureDCT=FALSE;
char    encoder_name[1024];
const char * hostname;

/*===============================*
 * INTERNAL PROCEDURE prototypes *
 *===============================*/

static void Usage _ANSI_ARGS_((void));
static void CompileTests _ANSI_ARGS_((void));


/*================================*
 * External PROCEDURE prototypes  *
 *================================*/

void init_idctref _ANSI_ARGS_((void));
void init_fdct _ANSI_ARGS_((void));



static const char *
getHostName(void) {
/*----------------------------------------------------------------------------
   Return the host name of this system.
-----------------------------------------------------------------------------*/
    struct utsname utsname;
    int rc;

    rc = uname(&utsname);

    if (rc != 0)
        pm_error("Unable to find out host name.  "
                 "uname() failed with errno %d (%s)", errno, strerror(errno));

    return strdup(utsname.nodename);
}



static void
encodeSomeFrames(enum frameContext const context, 
                 int               const frameStart,
                 int               const frameEnd,
                 int32             const qtable[],
                 int32             const niqtable[],
                 int               const numFrames,
                 FILE *            const ofp,
                 const char *      const outputFileName,
                 boolean           const printStats,
                 unsigned int *    const encodeTimeP) {
    
    time_t framesTimeStart, framesTimeEnd;
    unsigned int inputFrameBits;
    unsigned int totalBits;

    if (!realQuiet)
        fprintf(stdout, "%s:  ENCODING FRAMES %d-%d to file '%s'\n",
                hostname, frameStart, frameEnd, outputFileName);

    time(&framesTimeStart);
    if (printStats)
        PrintStartStats(framesTimeStart, frameStart, frameEnd);

    GenMPEGStream(context, frameStart, frameEnd,
                  customQtable, customNIQtable,
                  numInputFiles, ofp,
                  outputFileName, &inputFrameBits, &totalBits);

    time(&framesTimeEnd);

    *encodeTimeP = (unsigned int)(framesTimeEnd - framesTimeEnd);

    if (!realQuiet)
        fprintf(stdout, "%s:  COMPLETED FRAMES %d-%d (%u seconds)\n",
                hostname, frameStart, frameEnd, *encodeTimeP);

    if (!printStats)
        PrintEndStats(framesTimeEnd, inputFrameBits, totalBits);
}




static void
encodeFrames(boolean      const childProcess,
             const char * const masterHostname,
             int          const masterPortNumber,
             int          const whichGOP,
             int          const whichFrameStart,
             int          const whichFrameEnd,
             int32        const qtable[],
             int32        const niqtable[],
             int          const numFrames,
             FILE *       const ofp,
             const char * const outputFileName) {

    enum frameContext context;
    unsigned int      lastEncodeTime;
        /* How long it took the encoder to do the last set of frames */
    boolean           printStats;
        /* We want the encoder to print start & end stats */

    if (whichGOP != -1) {
        /* He wants just one particular GOP from the middle of the movie. */
        ComputeGOPFrames(whichGOP, &frameStart, &frameEnd, numFrames);
        context = CONTEXT_GOP;
    } else if (whichFrameStart != -1) {
        /* He wants some pure frames from the middle of the movie */
        frameStart = whichFrameStart;
        frameEnd   = whichFrameEnd;
        context = CONTEXT_JUSTFRAMES;
    } else {
        /* He wants the whole movie */
        frameStart = 0;
        frameEnd   = numFrames - 1;
        context = CONTEXT_WHOLESTREAM;
    }
    
    printStats = childProcess;

    encodeSomeFrames(context, frameStart, frameEnd,
                     customQtable, customNIQtable,
                     numInputFiles, ofp,
                     outputFileName, printStats,
                     &lastEncodeTime);

    if (childProcess) {
        boolean moreWorkToDo;
        
        /* A child is not capable of generating GOP or stream headers */
        assert(context == CONTEXT_JUSTFRAMES);
        
        moreWorkToDo = TRUE;  /* initial assumption */
        while (moreWorkToDo) {
            int nextFrameStart, nextFrameEnd;

            NotifyMasterDone(masterHostname, masterPortNumber, machineNumber, 
                             lastEncodeTime, &moreWorkToDo,
                             &nextFrameStart, &nextFrameEnd);
            if (moreWorkToDo)
                encodeSomeFrames(CONTEXT_JUSTFRAMES, 
                                 nextFrameStart, nextFrameEnd,
                                 customQtable, customNIQtable,
                                 numInputFiles, NULL,
                                 outputFileName, FALSE,
                                 &lastEncodeTime);
        }
    }
}




static void
runMaster(int          const numInputFiles,
          const char * const paramFileName,
          const char * const outputFileName) {

    if (paramFileName[0] != '/' && paramFileName[0] != '~')
        pm_error("For parallel mode, you must "
                 "use an absolute path for parameter file.  "
                 "You specified '%s'", paramFileName);
    else
        MasterServer(numInputFiles, paramFileName, outputFileName);
}



/*===========================================================================*
 *
 * main
 *
 *	see man page.  run without arguments to see usage
 *
 * RETURNS:	0 if all is well; 1 on most if not all errors
 *
 *===========================================================================*/
int
main(int argc, char **argv) {
    FILE *ofp = NULL;
    register int idx;
    int	    function = ENCODE_FRAMES;
    int	    maxMachines = 0x7fffffff;
    int	    outputFrames = 0;
    time_t  initTimeStart;
    const char * paramFileName;
    const char * masterHostname;
    int	    masterPortNumber;

    ppm_init(&argc, argv);

    strcpy(encoder_name, argv[0]);

    CompileTests();

    time(&initTimeStart);

    if (argc-1 < 1)
        pm_error("You must specify at least one argument: the parameter "
                 "file name");

    SetStatFileName("");

    hostname = getHostName();

    /* parse the arguments */
    idx = 1;
    while ( idx < argc-1 ) {
        if ( argv[idx][0] != '-' )
            pm_error("argument '%s', which must be an option because "
                     "it is not the last argument, "
                     "does not start with '-'", argv[idx]);

        if ( strcmp(argv[idx], "-stat") == 0 ) {
            if ( idx+1 < argc-1 ) {
                SetStatFileName(argv[idx+1]);
                idx += 2;
            } else {
                Usage();
            }
        } else if ( strcmp(argv[idx], "-gop") == 0 ) {
            if ( (function != ENCODE_FRAMES) || (frameStart != -1) ) {
                Usage();
            }

            if ( idx+1 < argc-1 ) {
                whichGOP = atoi(argv[idx+1]);
                idx += 2;
            } else {
                Usage();
            }
        } else if ( strcmp(argv[idx], "-frames") == 0 ) {
            if ( (function != ENCODE_FRAMES) || (whichGOP != -1) ) {
                Usage();
            }

            if ( idx+2 < argc-1 ) {
                frameStart = atoi(argv[idx+1]);
                frameEnd = atoi(argv[idx+2]);

                if ( (frameStart > frameEnd) || (frameStart < 0) ) {
                    fprintf(stderr, "ERROR:  bad frame numbers!\n");
                    Usage();
                }

                idx += 3;
            } else {
                Usage();
            }
        } else if ( strcmp(argv[idx], "-combine_gops") == 0 ) {
            if ( (function != ENCODE_FRAMES) || (whichGOP != -1) || 
                 (frameStart != -1) ) {
                Usage();
            }

            function = COMBINE_GOPS;
            idx++;
        } else if ( strcmp(argv[idx], "-combine_frames") == 0 ) {
            if ( (function != ENCODE_FRAMES) || (whichGOP != -1) ||
                 (frameStart != -1) ) {
                Usage();
            }

            function = COMBINE_FRAMES;
            idx++;
        } else if ( strcmp(argv[idx], "-child") == 0 ) {
            if ( idx+7 < argc-1 ) {
                int combinePortNumber;
                    /* This used to be important information, when the child
                       notified the combine server.  Now the master notifies
                       the combine server after the child notifies the master
                       it is done.  So this value is unused.
                    */
                masterHostname = argv[idx+1];
                masterPortNumber = atoi(argv[idx+2]);
                ioPortNumber = atoi(argv[idx+3]);
                combinePortNumber = atoi(argv[idx+4]);
                decodePortNumber = atoi(argv[idx+5]);
                machineNumber = atoi(argv[idx+6]);
                remoteIO = atoi(argv[idx+7]);

                IOhostName = masterHostname;
            } else
                pm_error("Not enough option values for -child option.  "
                         "Need 7.");

            childProcess = TRUE;
            idx += 8;
        } else if ( strcmp(argv[idx], "-io_server") == 0 ) {
            if ( idx+2 < argc-1 ) {
                masterHostname = argv[idx+1];
                masterPortNumber = atoi(argv[idx+2]);
            } else {
                Usage();
            }

            ioServer = TRUE;
            idx += 3;
        } else if ( strcmp(argv[idx], "-output_server") == 0 ) {
            if ( idx+3 < argc-1 ) {
                masterHostname = argv[idx+1];
                masterPortNumber = atoi(argv[idx+2]);
                outputFrames = atoi(argv[idx+3]);
            } else {
                pm_error("-output_server option requires 3 option values.  "
                         "You specified %d", argc-1 - idx);
            }

            function = COMBINE_FRAMES;
            outputServer = TRUE;
            idx += 4;
        } else if ( strcmp(argv[idx], "-decode_server") == 0 ) {
            if ( idx+3 < argc-1 ) {
                masterHostname = argv[idx+1];
                masterPortNumber = atoi(argv[idx+2]);
                outputFrames = atoi(argv[idx+3]);
            } else {
                Usage();
            }

            function = COMBINE_FRAMES;
            decodeServer = TRUE;
            idx += 4;
        } else if ( strcmp(argv[idx], "-nice") == 0 ) {
            niceProcesses = TRUE;
            idx++;
        } else if ( strcmp(argv[idx], "-max_machines") == 0 ) {
            if ( idx+1 < argc-1 ) {
                maxMachines = atoi(argv[idx+1]);
            } else {
                Usage();
            }

            idx += 2;
        } else if ( strcmp(argv[idx], "-quiet") == 0 ) {
            if ( idx+1 < argc-1 ) {
                quietTime = atoi(argv[idx+1]);
            } else {
                Usage();
            }

            idx += 2;
        } else if ( strcmp(argv[idx], "-realquiet") == 0 ) {
            realQuiet = TRUE;
            idx++;
        } else if (( strcmp(argv[idx], "-float_dct") == 0 ) ||
                   ( strcmp(argv[idx], "-float-dct") == 0 )) {
            pureDCT = TRUE;
            init_idctref();
            init_fdct();
            idx++;
        } else if ( strcmp(argv[idx], "-no_frame_summary") == 0 ) {
            if ( idx < argc-1 ) {
                frameSummary = FALSE;
            } else {
                Usage();
            }

            idx++;
        } else if ( strcmp(argv[idx], "-snr") == 0 ) {
            printSNR = TRUE;
            idx++;
        } else if ( strcmp(argv[idx], "-mse") == 0 ) {
            printSNR =  printMSE = TRUE;
            idx++;
        } else if ( strcmp(argv[idx], "-debug_sockets") == 0 ) {
            debugSockets = TRUE;
            idx++;
        } else if ( strcmp(argv[idx], "-debug_machines") == 0 ) {
            debugMachines = TRUE;
            idx++;
        } else if ( strcmp(argv[idx], "-bit_rate_info") == 0 ) {
            if ( idx+1 < argc-1 ) {
                showBitRatePerFrame = TRUE;
                SetBitRateFileName(argv[idx+1]);
                idx += 2;
            } else {
                Usage();
            }
        } else if ( strcmp(argv[idx], "-mv_histogram") == 0 ) {
            computeMVHist = TRUE;
            idx++;
        } else {
            pm_error("Unrecognized option: '%s'", argv[idx]);
        }
    }

    paramFileName = argv[argc-1];

    if ( ! ReadParamFile(paramFileName, function) )
        pm_error("Failed to read parameter file named '%s'", paramFileName);

    /* Jim Boucher's stuff:
       if we are using a movie format then break up into frames*/
    if ( (!childProcess) && (baseFormat == JMOVIE_FILE_TYPE) ) {
        JM2JPEG();
    }

    if ( printSNR || (referenceFrame == DECODED_FRAME) ) {
        decodeRefFrames = TRUE;
    }

    numMachines = min(numMachines, maxMachines);

    Tune_Init();
    Frame_Init();

    if (specificsOn) Specifics_Init();

    ComputeFrameTable();

    if ( ioServer ) {
        IoServer(numInputFiles, masterHostname, masterPortNumber);
        return 0;
    } else if ( outputServer ) {
        CombineServer(outputFrames, outputFileName, 
                      masterHostname, masterPortNumber);
        return 0;
    } else if ( decodeServer ) {
        DecodeServer(outputFrames, outputFileName, 
                     masterHostname, masterPortNumber);
        return 0;
    }

    if ( (frameStart == -1) &&
         ((numMachines == 0) || (function != ENCODE_FRAMES)) ) {
        if ( (ofp = fopen(outputFileName, "wb")) == NULL ) {
            fprintf(stderr, "ERROR:  Could not open output file!\n");
            exit(1);
        }
    }

    if ( function == ENCODE_FRAMES ) {
        if ( (numMachines == 0) || (frameStart != -1) ) {
            encodeFrames(childProcess, masterHostname, masterPortNumber,
                         whichGOP, frameStart, frameEnd,
                         customQtable, customNIQtable,
                         numInputFiles, ofp,
                         outputFileName);

        } else
            runMaster(numInputFiles, paramFileName, outputFileName);
    } else if ( function == COMBINE_GOPS ) {
        GOPStoMPEG(numInputFiles, outputFileName, ofp);
    } else if ( function == COMBINE_FRAMES ) {
        FramesToMPEG(numInputFiles, outputFileName, ofp, FALSE);
    }

    Frame_Exit();

    strfree(hostname);

    return 0;	/* all is well */
}


/*=====================*
 * INTERNAL PROCEDURES *
 *=====================*/

/*===========================================================================*
 *
 * Usage
 *
 *	prints out usage for the program
 *
 * RETURNS:	nothing
 *
 * SIDE EFFECTS:    none
 *
 *===========================================================================*/
static void
Usage()
{
    fprintf(stderr, "Usage:  ppmtompeg [options] param_file\n");
    fprintf(stderr, "Options:\n");
    fprintf(stderr, "\t-stat stat_file:  append stats to stat_file\n");
    fprintf(stderr, "\t-quiet n:  don't report remaining time for at least n seconds\n");
    fprintf(stderr, "\t-realquiet:  output nothing at all if successful\n");
    fprintf(stderr, "\t-no_frame_summary:  suppress frame summary lines\n");
    fprintf(stderr, "\t-float_dct:  use more accurate floating point DCT\n");
    fprintf(stderr, "\t-gop gop_num:  encode only the numbered GOP\n");
    fprintf(stderr, "\t-combine_gops:  combine GOP files instead of encode\n");
    fprintf(stderr, "\t-frames first_frame last_frame:  encode only the specified frames\n");
    fprintf(stderr, "\t-combine_frames:  combine frame files instead of encode\n");
    fprintf(stderr, "\t-nice:  run slave processes nicely\n");
    fprintf(stderr, "\t-max_machines num_machines:  use at most num_machines machines\n");
    fprintf(stderr, "\t-snr:  print signal-to-noise ratio\n");
    fprintf(stderr, "\t-bit_rate_info rate_file:  put bit rate in specified file\n");
    fprintf(stderr, "\t-mv_histogram:  show histograms of motion vectors\n");
    exit(1);

/* extended usage (used by parallel code; shouldn't be called by user):
    -child parallelHostName portNumber ioPortNumber combinePortNumber machineNumber remote
    -io_server parallelHostName portNumber
    
    (remote = 1 if need to use ioPortNumber)
 */
}


static void
CompileTests()
{

    /* There was code here (assert() calls) that verified that uint16
       is 16 bits, etc.  It caused compiler warnings that said, "Of
       course it is!"  (actually, "statement has no effect").  There
       isn't enough chance that uint16, etc. are defined incorrectly
       to warrant those asserts.  2000.05.07
    */

    if ( (-8 >> 3) != -1 ) {
	fprintf(stderr, "ERROR:  Right shifts are NOT arithmetic!!!\n");
	fprintf(stderr, "Change >> to multiplies by powers of 2\n");
	exit(1);
    }
}
