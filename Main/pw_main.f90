        PROGRAM pw_main

        USE pw_module
        USE pw_constant
        USE pw_io_module, ONLY : iooutcar

        IMPLICIT NONE

        LOGICAL :: lfft = .FALSE.
        REAL :: start, finish

        CALL cpu_time(start)
        CALL pw_init()
        CALL cpu_time(finish)
        WRITE(iooutcar, *) "====== pw code initialization done ======"
        WRITE(iooutcar, '("TIME = ", f6.3, " seconds")') finish - start
!====== READ INCAR ===========================================================
        CALL cpu_time(start)
        CALL read_input()
        CALL cpu_time(finish)
        WRITE(iooutcar, *) "============ Read INCAR done ============"
        WRITE(iooutcar, '("TIME = ", f6.3, " seconds")') finish - start
!====== CONSTRUCT GSPACE =====================================================
        CALL cpu_time(start)
        CALL gspace()
        CALL cpu_time(finish)
        WRITE(iooutcar, *) "======== G-Space generation done ========"
        WRITE(iooutcar, '("TIME = ", f6.3, " seconds")') finish - start
!====== LOCAL POTENTIAL ======================================================
        CALL cpu_time(start)
        CALL structral_factor()
        CALL local_pp()
        CALL v_local()
        CALL cpu_time(finish)
        WRITE(iooutcar, *) "==== Local potential generation done ===="
        WRITE(iooutcar, '("TIME = ", f6.3, " seconds")') finish - start
!====== FAST FOURIER TRANSFORM ===============================================
        IF(lfft) THEN
          CALL cpu_time(start)
          CALL sphere2box()
          CALL fft()
          CALL cpu_time(finish)
          WRITE(iooutcar, *) "======= Local potential FFT done ========"
          WRITE(iooutcar, '("TIME = ", f6.3, " seconds")') finish - start
        ENDIF
!=============================================================================

!====== KINETIC PART =========================================================
        CALL cpu_time(start)
        CALL kinetic()
        CALL cpu_time(finish)
        WRITE(iooutcar, *) "====== Kinetic part generation done ====="
        WRITE(iooutcar, '("TIME = ", f6.3, " seconds")') finish - start
!====== KINETIC + LOCAL Hamiltonian ==========================================
        CALL cpu_time(start)
        CALL hamiltonian()
        CALL cpu_time(finish)
        WRITE(iooutcar, *) "====== Hamiltonian generation done ======"
        WRITE(iooutcar, '("TIME = ", f6.3, " seconds")') finish - start
        CALL cpu_time(start)
        CALL diagonalize()
        CALL cpu_time(finish)
        WRITE(iooutcar, *) "========= Diagonalization done =========="
        WRITE(iooutcar, '("TIME = ", f12.3, " seconds")') finish - start
!!============================================================================
        CALL pw_end()

!!===== SOVING HAMILTONIAN ===================================================
!!       ALLOCATE(W(num_G))
!!       CALL eigenvalue(ioeigenvalue, iowavecar, num_G, H, W)
!!       CLOSE(ioeigenvalue)
!!       CLOSE(iowavecar)
!!       DEALLOCATE(H, W)
!!============================================================================
        STOP
        END PROGRAM pw_main
