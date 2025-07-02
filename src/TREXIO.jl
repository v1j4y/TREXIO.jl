module TREXIO

# Write your package code here.
    ###
    using Libdl
    using CBinding
    MKLROOT = "/opt/intel/oneapi/mkl/2023.2.0/"
    CMPROOT = "/opt/intel/oneapi/compiler/2023.2.1/"
    flags = RTLD_LAZY|RTLD_DEEPBIND|RTLD_GLOBAL
    dlopen(joinpath(MKLROOT,"lib/intel64/libmkl_core.so"),flags)
    dlopen(joinpath(MKLROOT,"lib/intel64/libmkl_gnu_thread.so"),flags)
    dlopen(joinpath(MKLROOT,"lib/intel64/libmkl_intel_lp64.so"),flags)
    dlopen(joinpath(MKLROOT,"lib/intel64/libmkl_sequential.so"),flags)
    dlopen(joinpath(CMPROOT,"linux/compiler/lib/intel64_lin/libintlc.so.5"),flags)
    dlopen(joinpath(CMPROOT,"linux/compiler/lib/intel64_lin/libimf.so"),flags)
    dlopen(joinpath(CMPROOT,"linux/compiler/lib/intel64_lin/libsvml.so"),flags)
    dlopen(joinpath(CMPROOT,"linux/compiler/lib/intel64_lin/libifcoremt.so.5"),flags)
    dlopen(joinpath(CMPROOT,"linux/compiler/lib/intel64_lin/libifport.so.5"),flags)
    dlopen(joinpath(MKLROOT,"lib/intel64/libmkl_sequential.so"),flags)
    dlopen(joinpath(CMPROOT,"linux/compiler/lib/intel64_lin/libiomp5.so"),flags)
    c`-std=c99 -fparse-all-comments -Wall -DGO_FAST=1 -I/home/chilkuri/anaconda3/envs/trexpy3/include -I/home/chilkuri/Documents/dev/TREX/trexio/src/ -L/home/chilkuri/anaconda3/envs/trexpy3/lib -ltrexio`
    const c"int8_t" = Int8
    const c"int32_t" = Int32
    const c"int64_t" = Int64
    const c"uint32_t" = UInt32
    const c"uint64_t" = UInt64

    c"""
    #include <stdint.h>
    #include <stdbool.h>
    """ji

    c"""
      #include "trexio_private.h"
      #include "trexio_s.h"
      #include "trexio_text.h"
      #include "trexio_hdf5.h"
      #include "trexio.h"
    """ji
    ###
end
