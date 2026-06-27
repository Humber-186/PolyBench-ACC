/**
 * 3mm.cuh: This file is part of the PolyBench/GPU 1.0 test suite.
 *
 *
 * Contact: Scott Grauer-Gray <sgrauerg@gmail.com>
 * Will Killian <killian@udel.edu>
 * Louis-Noel Pouchet <pouchet@cse.ohio-state.edu>
 * Web address: http://www.cse.ohio-state.edu/~pouchet/software/polybench/GPU
 */

#ifndef THREEMM_H
# define THREEMM_H

/* GPIDL test runners pass dimensions with prefixed macros to avoid polluting CUDA headers. */
# if defined(GPIDL_TSTEPS) && !defined(TSTEPS)
#  define TSTEPS GPIDL_TSTEPS
# endif
# if defined(GPIDL_N) && !defined(N)
#  define N GPIDL_N
# endif
# if defined(GPIDL_M) && !defined(M)
#  define M GPIDL_M
# endif
# if defined(GPIDL_NI) && !defined(NI)
#  define NI GPIDL_NI
# endif
# if defined(GPIDL_NJ) && !defined(NJ)
#  define NJ GPIDL_NJ
# endif
# if defined(GPIDL_NK) && !defined(NK)
#  define NK GPIDL_NK
# endif
# if defined(GPIDL_NL) && !defined(NL)
#  define NL GPIDL_NL
# endif
# if defined(GPIDL_NM) && !defined(NM)
#  define NM GPIDL_NM
# endif
# if defined(GPIDL_NX) && !defined(NX)
#  define NX GPIDL_NX
# endif
# if defined(GPIDL_NY) && !defined(NY)
#  define NY GPIDL_NY
# endif
# if defined(GPIDL_NR) && !defined(NR)
#  define NR GPIDL_NR
# endif
# if defined(GPIDL_NQ) && !defined(NQ)
#  define NQ GPIDL_NQ
# endif
# if defined(GPIDL_NP) && !defined(NP)
#  define NP GPIDL_NP
# endif

/* Default to STANDARD_DATASET. */
# if !defined(MINI_DATASET) && !defined(SMALL_DATASET) && !defined(LARGE_DATASET) && !defined(EXTRALARGE_DATASET)
#  define STANDARD_DATASET
# endif

/* Do not define anything if the user manually defines the size. */
# if !defined(NI) && !defined(NJ) && !defined(NK) && !defined(NL) && !defined(NM)
/* Define the possible dataset sizes. */
#  ifdef MINI_DATASET
# define NI 128
# define NJ 128
# define NK 128
# define NL 128
# define NM 128
#  endif

#  ifdef SMALL_DATASET
# define NI 256
# define NJ 256
# define NK 256
# define NL 256
# define NM 256
#  endif

#  ifdef STANDARD_DATASET /* Default if unspecified. */
# define NI 512
# define NJ 512
# define NK 512
# define NL 512
# define NM 512
#  endif

#  ifdef LARGE_DATASET
# define NI 1024
# define NJ 1024
# define NK 1024
# define NL 1024
# define NM 1024
#  endif

#  ifdef EXTRALARGE_DATASET
# define NI 2048
# define NJ 2048
# define NK 2048
# define NL 2048
# define NM 2048
#  endif
# endif /* !N */

# define _PB_NI POLYBENCH_LOOP_BOUND(NI,ni)
# define _PB_NJ POLYBENCH_LOOP_BOUND(NJ,nj)
# define _PB_NK POLYBENCH_LOOP_BOUND(NK,nk)
# define _PB_NL POLYBENCH_LOOP_BOUND(NL,nl)
# define _PB_NM POLYBENCH_LOOP_BOUND(NM,nm)

# ifndef DATA_TYPE
#  define DATA_TYPE float
#  define DATA_PRINTF_MODIFIER "%0.2lf "
# endif

/* Thread block dimensions */
#define DIM_THREAD_BLOCK_X 32
#define DIM_THREAD_BLOCK_Y 8


#endif /* !THREEMM*/
