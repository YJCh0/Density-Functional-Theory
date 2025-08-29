        SUBROUTINE kinetic()

        USE pw_module,       ONLY : Ek, num_G2, Gsize 
        USE pw_io_module,    ONLY : iokinout, lkinout

        IMPLICIT NONE
        INTEGER :: i

        ALLOCATE(Ek(num_G2))
        Ek(:) = CMPLX(0.0D0, 0.0D0)

        DO i = 1, num_G2
          Ek(i) = CMPLX((Gsize(i)**2.0D0)/2.0D0, 0.0D0)
        ENDDO

        RETURN

        END SUBROUTINE kinetic
