# Makefile for FFTW

FF=ifort
FFLAGS=-o
SUBROUTINE=pw_module.f90\
           pw_constant.f90\
           pw_io_module.f90\
           pw_init.f90\
           pw_end.f90\
           read_input.f90\
           math_util.f90\
           sort.f90\
           gspace.f90\
           kinetic.f90\
           structral_factor.f90\
           local_pp.f90\
           potG.f90\
           potread.f90\
           v_local.f90\
           sphere2box.f90\
           fft.f90\
           hamiltonian.f90\
           diagonalize.f90
#	   hartree_potential.f90\
	   denreader.f90\

SUBOBJS=pw_module.o\
        pw_constant.o\
        pw_io_module.o\
        pw_init.o\
        pw_end.o\
        read_input.o\
        math_util.o\
        sort.o\
        gspace.o\
        kinetic.o\
        structral_factor.o\
        local_pp.o\
        potG.o\
        potread.o\
        v_local.o\
        sphere2box.o\
        fft.o\
        hamiltonian.o\
        diagonalize.o
#	hartree_potential.o\
	denreader.o\
 
MKLLIB=-L/opt/intel/MKL/2017.0-098/compilers_and_libraries_2017.0.098/linux/mkl/lib/intel64 -lmkl_lapack95_lp64 -lmkl_blas95_lp64 -lmkl_intel_lp64 -lmkl_intel_thread -lmkl_core -liomp5 -lpthread -lm
FFTLIB=-L/opt/intel/MKL/2017.0-098/compilers_and_libraries_2017.0.098/linux/mkl/lib/intel64 -lfftw3xc_intel

default: sub planewave.x

planewave.x : 
	$(FF) $(FFLAGS) $@ pw_main.f90 $(MKLLIB) $(FFTLIB) $(SUBOBJS)
sub :
	$(FF) -c $(SUBROUTINE) 
clean :
	rm *.o *.x *.mod
