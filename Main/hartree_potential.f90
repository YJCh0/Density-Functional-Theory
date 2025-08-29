        SUBROUTINE hartree_potential(ioharpot, b1, b2, b3, GvecN, num_G, Vol, Vha)

        IMPLICIT NONE
        INTEGER :: ioharpot
        INTEGER :: num_G
        INTEGER :: GvecN(num_G,3)
        INTEGER :: i, j
        INTEGER :: npoint
        REAL :: b1(3), b2(3), b3(3), Gvec(3)
        REAL :: G(3)
        REAL :: Gmag
        REAL :: deltaG
        REAL :: rho
        REAL :: Vol
        REAL, ALLOCATABLE :: Gk(:), rhoG(:)
        DOUBLE COMPLEX :: Vha(num_G, num_G)
        REAL, PARAMETER :: pi = 3.141592653589793238462643383279

        npoint = 1
        CALL denreader(Gk, rhoG, npoint, deltaG)
        ALLOCATE(Gk(npoint), rhoG(npoint))
        CALL denreader(Gk, rhoG, npoint, deltaG)
        rhoG(:) = rhoG(:)/Vol

        Vha(:,:) = CMPLX(0.0D0, 0.0D0)
        DO i = 1, num_G
          DO j = 1, num_G
            G(:) = GvecN(i,:) - GvecN(j,:)
            Gvec(:) = G(1)*b1(:) + G(2)*b2(:) + G(3)*b3(:)
            Gmag = SQRT(SUM(Gvec(:)**2))

            CALL potG(Gmag, rho, Gk, rhoG, npoint, deltaG)
            IF (i .NE. j) THEN
              Vha(i,j) = 4*pi*rho/(Gmag**2)
            ELSE
              Vha(i,j) = 0.0D0
            ENDIF
!            WRITE(ioharpot,*) Vha(i,j)
          ENDDO
        ENDDO
        WRITE(6,*) "Vha calculation finished"
        RETURN
        END SUBROUTINE hartree_potential
