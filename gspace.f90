        SUBROUTINE gspace()

        USE pw_module,       ONLY : b, Ecut_Har, lmax, mmax, nmax, &
                                    num_G, num_G2, GvecN, Gsize, Gidx, &
                                    N1, N2, N3, N
        USE pw_constant
        USE pw_io_module,    ONLY : iooutcar, iogspace, lgspace

        IMPLICIT NONE

        INTEGER :: p, q, r, indBOX
        INTEGER :: i, j, iG, iG2
        INTEGER, ALLOCATABLE :: boxlabel(:)
        REAL :: Gmax, Gmax2
        REAL :: norm_b1, norm_b2, norm_b3, norm_G
        REAL :: G_vec(3)

        Gmax = SQRT(2.0d0 * Ecut_Har)
        Gmax2 = 2.0d0 * SQRT(2.0d0 * Ecut_Har)
        CALL norm(b(1, :), norm_b1)
        CALL norm(b(2, :), norm_b2)
        CALL norm(b(3, :), norm_b3)
        lmax = FLOOR(Gmax2 / norm_b1) + 1
        mmax = FLOOR(Gmax2 / norm_b2) + 1
        nmax = FLOOR(Gmax2 / norm_b3) + 1
        N1 = 2 * lmax + 1
        N2 = 2 * mmax + 1
        N3 = 2 * nmax + 1
        N = N1 * N2 * N3
       
        num_G = 0
        num_G2 = 0
        DO p = -lmax, lmax
          DO q = -mmax, mmax
            DO r = -nmax, nmax
              G_vec(:) = p*b(1, :) + q*b(2, :) + r*b(3, :)
              CALL norm(G_vec(:), norm_G)
              IF(norm_G .LE. Gmax) THEN
                num_G = num_G + 1
              ENDIF
              IF(norm_G .LE. Gmax2) THEN
                num_G2 = num_G2 + 1
              ENDIF
            ENDDO
          ENDDO
        ENDDO
        ALLOCATE(GvecN(num_G2, 3), Gsize(num_G2))

        iG=0
        G_vec(:) = 0.0d0
        DO p = -lmax, lmax
          DO q = -mmax, mmax
            DO r = -nmax, nmax
              G_vec(:) = p*b(1, :) + q*b(2, :) + r*b(3, :)
              CALL norm(G_vec(:), norm_G)
              IF (norm_G .LE. Gmax2) THEN
                iG = iG + 1
                GvecN(iG, 1) = p
                GvecN(iG, 2) = q
                GvecN(iG, 3) = r
                Gsize(iG) = norm_G
              ENDIF
            ENDDO
          ENDDO
        ENDDO

        ALLOCATE(Gidx(-lmax:lmax, -mmax:mmax, -nmax:nmax))
        CALL sort()

        IF(lgspace) THEN
          WRITE(iogspace,*)"    l        m        n        G-size"
          DO i = 1, num_G2
            WRITE(iogspace,'(4(I,2X),F12.5)') (GvecN(i,j), j=1,3), &
                  Gidx(GvecN(i,1),GvecN(i,2),GvecN(i,3)), Gsize(i)
          ENDDO
        ENDIF
        WRITE(iooutcar,*)
        WRITE(iooutcar,*) "Gmax is ", Gmax
        WRITE(iooutcar,*) "lmax is ", lmax
        WRITE(iooutcar,*) "mmax is ", mmax
        WRITE(iooutcar,*) "nmax is ", nmax
        WRITE(iooutcar,*) "number of G Vecter within the G-sphere", num_G
        WRITE(iooutcar,*) "number of G Vecter within the 2G-sphere", num_G2

        RETURN

        END SUBROUTINE gspace
