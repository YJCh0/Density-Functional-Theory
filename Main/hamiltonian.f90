        SUBROUTINE hamiltonian()

        USE pw_module,       ONLY : num_G, GvecN, Vloc, Gidx, Ek, H
        USE pw_io_module,    ONLY : iohamout, lhamout

        IMPLICIT NONE

        INTEGER :: i, j
        INTEGER :: Gvec(3)

        ALLOCATE(H(num_G, num_G))        
        H(:,:) = CMPLX(0.0D0, 0.0D0)

        DO i = 1, num_G
          DO j = i, num_G
            IF(i .EQ. j) H(i, j) = H(i, j) + Ek(i)
            Gvec(:) = GvecN(i,:) - GvecN(j,:)
            H(i, j) = H(i, j) + Vloc(Gidx(Gvec(1), Gvec(2), Gvec(3)))
          ENDDO
          IF(lhamout) WRITE(iohamout, 1111) (H(i, j), j = 1, num_G)
        ENDDO
1111    FORMAT(<num_G>("(",E12.5,",",E12.5,")",2X))
        RETURN

        END SUBROUTINE hamiltonian
