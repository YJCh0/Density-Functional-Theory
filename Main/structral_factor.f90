        SUBROUTINE structral_factor()

        USE pw_module,       ONLY : strf, dapos, natom, GvecN, num_G2
        USE pw_constant,     ONLY : pi

        IMPLICIT NONE
        INTEGER :: i, j
        REAL :: gtau

        ALLOCATE(strf(natom, num_G2))
        strf(:,:) = CMPLX(0.0D0, 0.0D0)
        DO i = 1, natom
          DO j = 1, num_G2
            CALL dot(dapos(i,:), REAL(GvecN(j,:)), gtau)
            gtau = 2.0D0 * pi * gtau
            strf(i,j) = CMPLX(COS(gtau), SIN(gtau))
          ENDDO
        ENDDO

        RETURN

        END SUBROUTINE structral_factor
