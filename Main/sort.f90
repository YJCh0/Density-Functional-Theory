        SUBROUTINE sort()

        USE pw_module,       ONLY : num_G2, GvecN, Gsize, Gidx
        USE pw_io_module,    ONLY : iosort, lsort

        IMPLICIT NONE

        INTEGER :: ig, k
        INTEGER :: L, IR, J, I, N
        REAL, ALLOCATABLE ::  RA(:,:), RRA(:)
 
        ALLOCATE(RA(num_G2, 4), RRA(4))

        N = num_G2
        DO ig = 1, N
          DO k = 1, 3
            RA(ig, k) = REAL(GvecN(ig, k))
          ENDDO
          RA(ig, 4) = Gsize(ig)
        ENDDO

        L = N / 2 + 1
        IR = N
       
     10 CONTINUE
        IF(L .GT. 1) THEN
          L = L - 1
          RRA(:) = RA(L, :)
        ELSE
          RRA(:) = RA(IR, :)
          RA(IR, :) = RA(1, :)
          IR = IR - 1
          IF(IR .EQ. 1) THEN
            RA(1, :) = RRA(:)
            IF(lsort) THEN
              WRITE(iosort,'("       G-number", "     l", "         m", &
                        "         n", "         G-size")')
              DO i = 1, N
                WRITE(iosort,'(I, 4(3X, F12.5))') i, (RA(i, k), k=1, 4)
              ENDDO
            ENDIF
            DO ig = 1, N
              DO k = 1, 3
                GvecN(ig, k) = RA(ig, k)
              ENDDO
              Gsize(ig) = RA(ig, 4)
              Gidx(GvecN(ig, 1), GvecN(ig, 2), GvecN(ig, 3)) = ig
            ENDDO
            RETURN
          ENDIF
        ENDIF
        I = L
        J = L + L
     20 IF(J .LE. IR) THEN
          IF(J < IR) THEN
            IF(RA(J, 4) < RA(J+1, 4)) J = J+1
          ENDIF
          IF(RRA(4) < RA(J, 4)) THEN
            RA(I, :) = RA(J, :)
            I = J
            J = J + J
          ELSE
            J = IR + 1
          ENDIF
          GOTO 20
        ENDIF
        RA(I, :) = RRA(:)
        GOTO 10

        END SUBROUTINE sort

! Used Jean Pierre Moreau's sorting code
! original code is in
! http://jean-pierre.moreau.pagesperso-orange.fr/Fortran/sort3_f90.txt
