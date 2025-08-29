        SUBROUTINE fft()

        USE pw_module,       ONLY : N1, N2, N3, N, num_G2, GBox, RBox
        USE pw_constant,     ONLY : pi
        USE pw_io_module,    ONLY : iofftout, iolocpot, lfftout, llocpot

        IMPLICIT NONE

        INTEGER(KIND=8) :: plan
        INTEGER :: i, j, k
        DOUBLE PRECISION :: mag(0:N1-1, 0:N2-1, 0:N3-1)
       
        CALL DFFTW_PLAN_DFT_3D(plan, N1, N2, N3, GBox, RBox, -1, 64)
        CALL DFFTW_EXECUTE_DFT(plan, GBox, RBox)
        CALL DFFTW_DESTROY_PLAN(plan)

        mag(:,:,:) = 0.0D0
        DO i = 0, N1-1
          DO j = 0, N2-1
            DO k = 0, N3-1
              mag(i,j,k) = DBLE(RBox(i,j,k))
              IF(lfftout) WRITE(80,'(3(I,2X), 5(2X,F15.10))') i, j, k, GBox(i, j, k), RBox(i, j, k), mag(i, j, k)
            ENDDO
          ENDDO
        ENDDO

        IF(llocpot) THEN
          WRITE(81,*) N1, N2, N3
          WRITE(81,*) (((mag(i,j,k),i=0,N1-1),j=0,N2-1),k=0,N3-1)
        ENDIF

        RETURN

        END SUBROUTINE fft
