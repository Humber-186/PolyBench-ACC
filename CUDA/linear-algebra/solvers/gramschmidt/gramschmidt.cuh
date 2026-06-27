/**
 * gramschmidt.cuh: This file is part of the PolyBench/GPU 1.0 test suite.
 *
 *
 * Contact: Scott Grauer-Gray <sgrauerg@gmail.com>
 * Will Killian <killian@udel.edu>
 * Louis-Noel Pouchet <pouchet@cse.ohio-state.edu>
 * Web address: http://www.cse.ohio-state.edu/~pouchet/software/polybench/GPU
 */

#ifndef GRAMSCHMIDT_CUH
# define GRAMSCHMIDT_CUH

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
# if !defined(NI) && !defined(NJ)
/* Define the possible dataset sizes. */
#  ifdef MINI_DATASET
#define NI 512
#define NJ 512
#  endif

#  ifdef SMALL_DATASET
#define NI 1024
#define NJ 1024
#  endif

#  ifdef STANDARD_DATASET /* Default if unspecified. */
#define NI 2048
#define NJ 2048
#  endif

#  ifdef LARGE_DATASET
#define NI 4096
#define NJ 4096
#  endif

#  ifdef EXTRALARGE_DATASET
#define NI 8192
#define NJ 8192
#  endif
# endif /* !N */

# define _PB_NI POLYBENCH_LOOP_BOUND(NI,ni)
# define _PB_NJ POLYBENCH_LOOP_BOUND(NJ,nj)

# ifndef DATA_TYPE
#  define DATA_TYPE float
#  define DATA_PRINTF_MODIFIER "%0.2lf "
# endif

/* Thread block dimensions */
#define DIM_THREAD_BLOCK_X 256
#define DIM_THREAD_BLOCK_Y 1

#endif /* !GRAMSCHMIDT*/