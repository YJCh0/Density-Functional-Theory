        SUBROUTINE sphere2box() 
        USE pw_module,       ONLY : N1, N2, N3, num_G2, GvecN, Vloc, &
                                    lmax, mmax, nmax, GBox, RBox
        USE pw_io_module,    ONLY : iospbox, lspbox

        IMPLICIT NONE

        INTEGER :: p, q, r
        INTEGER :: i

        ALLOCATE(GBox(0:N1-1, 0:N2-1, 0:N3-1))
        ALLOCATE(RBox(0:N1-1, 0:N2-1, 0:N3-1))

        DO i = 1, num_G2
          p = GvecN(i,1)
          q = GvecN(i,2)
          r = GvecN(i,3)

          IF (p .LT. 0) p = p + N1
          IF (q .LT. 0) q = q + N2
          IF (r .LT. 0) r = r + N3

          GBox(p,q,r) = Vloc(i)

          IF(lspbox) WRITE(70,*) p, q, r, Vloc(i)
        ENDDO

        RETURN

        END SUBROUTINE sphere2box
