        SUBROUTINE local_pp()

        USE pw_module,       ONLY : b, GvecN, num_G2, cntype, ntype, &
                                    Vol, Vl, Gk, Vk
        USE pw_constant,     ONLY : pi

        IMPLICIT NONE

        INTEGER :: npoint
        INTEGER :: i, j
        REAL :: Zpsp
        REAL :: Gmag
        REAL :: deltaG
        REAl :: Vx
        REAL :: Gvec(3)

        ALLOCATE(Vl(ntype, num_G2))
        Vl(:,:) = CMPLX(0.0D0, 0.0D0)

        DO i = 1, ntype 
          CALL potreader(cntype(i), Zpsp, npoint, deltaG)
          DO j = 1, num_G2
            Gvec(:) = GvecN(j, 1)*b(1, :) + GvecN(j,2)*b(2, :) + GvecN(j,3)*b(3, :)
            Gmag = SQRT(SUM(Gvec(:)**2))
            CALL potG(Gmag, Vx, Gk, Vk, npoint, deltaG)

!            IF (Gmag .NE. 0.0D0) Vx = Vx - 4*pi*Zpsp/(Gmag**2)

            Vl(i,j) = CMPLX(Vx, 0.0D0)
          ENDDO

          Vl(i,:) = Vl(i,:) / Vol
          DEALLOCATE(Gk, Vk)
        ENDDO
        RETURN
        END SUBROUTINE local_pp
