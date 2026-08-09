/**
 * atax.cuh: This file is part of the PolyBench/GPU 1.0 test suite.
 *
 *
 * Contact: Scott Grauer-Gray <sgrauerg@gmail.com>
 * Will Killian <killian@udel.edu>
 * Louis-Noel Pouchet <pouchet@cse.ohio-state.edu>
 * Web address: http://www.cse.ohio-state.edu/~pouchet/software/polybench/GPU
 */

#ifndef ATAX_CUH
# define ATAX_CUH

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
# if !defined(NX) && !defined(NY)
/* Define the possible dataset sizes. */
#  ifdef MINI_DATASET
#define NX 1024
#define NY 1024
#  endif

#  ifdef SMALL_DATASET
#define NX 2048
#define NY 2048
#  endif

#  ifdef STANDARD_DATASET /* Default if unspecified. */
#define NX 4096
#define NY 4096
#  endif

#  ifdef LARGE_DATASET
#define NX 8192
#define NY 8192
#  endif

#  ifdef EXTRALARGE_DATASET
#define NX 16384
#define NY 16384
#  endif
# endif /* !N */

# define _PB_NX POLYBENCH_LOOP_BOUND(NX,nx)
# define _PB_NY POLYBENCH_LOOP_BOUND(NY,ny)

# ifndef DATA_TYPE
#  define DATA_TYPE float
#  define DATA_PRINTF_MODIFIER "%0.2lf "
# endif

/* Thread block dimensions */
#ifndef DIM_THREAD_BLOCK_X
#define DIM_THREAD_BLOCK_X 32
#endif
#ifndef DIM_THREAD_BLOCK_Y
#define DIM_THREAD_BLOCK_Y 8
#endif


#endif /* !ATAX*/
