        SUBROUTINE v_local()

        USE pw_module,       ONLY : num_G2, natom, ntype, natype, vl, &
                                    strf, Vloc
        USE pw_io_module,    ONLY : iovloc, lvloc

        IMPLICIT NONE

        INTEGER :: i, j, k
        INTEGER :: atidx

        ALLOCATE(Vloc(num_G2))
        Vloc(:) = CMPLX(0.0D0, 0.0D0)


        atidx = 0
        DO i = 1, ntype
          DO j = 1, natype(i)
            atidx = atidx + 1
            DO k = 1, num_G2
              Vloc(k) = Vloc(k) + Vl(i,k) * strf(atidx,k)
            ENDDO
          ENDDO
        ENDDO

        IF(lvloc) THEN
          DO k = 1, num_G2
            WRITE(iovloc,*) Vloc(k)
          ENDDO
        ENDIF


        RETURN

        END SUBROUTINE v_local
