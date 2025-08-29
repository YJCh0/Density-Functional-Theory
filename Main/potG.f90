        SUBROUTINE potG(Gm, Vx, Gk, Vk, npoint, deltaG)
! This subroutine and returns the potential value(Vx)
! input: Gm,Gk(npoint),Vk(npoint)
! output: Vx 
        REAL :: Gk(npoint), Vk(npoint)
        
        Vx = 0.0
        ig = Gm / deltaG
        IF((ig .GE. 1) .AND. (ig .LE. (npoint-1))) THEN
          Ga = Gk(ig)
          Gb = Gk(ig + 1)
          Va = Vk(ig)
          Vb = Vk(ig + 1)
          Vx = Va + (Vb-Va)*(Gm - Ga)/(Gb-Ga)
        ELSEIF(ig .EQ. 0) THEN
          Vx = Vk(1)
        ELSEIF(ig .GE. npoint) THEN
          Vx = Vk(npoint)
        ENDIF

        RETURN

        END SUBROUTINE potG
