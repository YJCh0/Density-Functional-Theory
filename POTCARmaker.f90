! This  program illusterate how to make the POTCAR file
        PROGRAM POTCAR

        IMPLICIT NONE

        INTEGER :: i, k, Nstep, Mstep
        REAL :: G, j0
        REAL :: Vtest, rho_r
        REAL :: Vreal
        REAL :: Zpsp = 3
        REAL :: r_c = 2.40
        REAL :: wtmp
        REAL :: rinf, Gmax
        REAL :: deltar, deltaG
        REAL :: rk
        REAL :: sum , rsum
        REAL :: rho_t
        CHARACTER(LEN=3) :: cntype ="Al"
        CHARACTER(LEN=10) :: fname
        REAL, PARAMETER :: pi = 3.141592653589793238462643383279
  
        Mstep = 10000
        rinf = 10.0
        deltar = rinf/Mstep
 
        Gmax = 50.00
        Nstep = 1000
        deltaG = Gmax/Nstep

        WRITE(fname, *) "POTCAR_"//cntype
        OPEN(106, FILE=fname)
        rsum = 0.0D0
        DO i = 1, Mstep
          rk = deltar * i
          rsum = rsum + 4.0D0 * pi * (rk**2) * rho_r(rk) * deltar
        ENDDO
        WRITE(106, *) 'Delta G=', deltaG ,Nstep
        WRITE(106, *) 'Pseudo Atom Nuber=', Zpsp
        WRITE(106, *) 'Radius Cutoff=', r_c
        DO i = 1, Nstep
          G = deltaG*i
          sum = 0.0D0
          rho_t = 0.0D0
          DO k = 1, Mstep
            rk = deltar*k
            wtmp = 4.0D0*pi*(rk*SIN(G*rk)/G)*Vtest(rk, Zpsp, r_c)*deltar
            sum = sum + wtmp
          ENDDO 
          WRITE(106, *) G, sum
        ENDDO
        WRITE(106,*)"Initial Charge Density G-component"
        DO i = 1, Nstep
          G = deltaG*i
          rho_t = 0.0D0
          DO k = 1, Mstep
            rk = deltar*k
            rho_t = rho_t + (4.0D0 * pi * (rk**2) * (rho_r(rk)/rsum) * deltar * j0(G*rk))
          ENDDO 
          WRITE(106, *) G, rho_t
        ENDDO
        STOP
        END PROGRAM POTCAR
!============================================
!============================================
        FUNCTION Vreal(r, Zpsp, r_c)
        IF (r .LE. r_c) THEN
          Vreal = Zpsp/(r_c**3)*r**2-2*Zpsp/r_c
        ELSE
          Vreal = -Zpsp/r
        ENDIF
        RETURN
        END FUNCTION
!============================================
!============================================
        FUNCTION rho_r(r)
        a0 = 0.52917720859
        IF (r .LE. 10.0) THEN
          rho_r = (1.0D0-((r/10.0D0)**2))*EXP(-(r**2)/a0)
        ELSE
          rho_r = 0.0D0
        ENDIF
        RETURN
        END FUNCTION
!============================================
!============================================
        FUNCTION j0(X)
        REAL j0
        IF (X .EQ. 0.0D0) THEN
          J0 = 1.0D0
        ELSE
          J0 = SIN(X) / X
        ENDIF
        RETURN
        END FUNCTION
!===========================================
        FUNCTION Vtest(r, Zpsp, r_c)
        pi = 3.141592653589793238462643383279
        IF (r .LE. r_c) THEN
          Vtest = -Zpsp*(COS(pi*r/(r_c))+1.0D0)
        ELSE
          Vtest = 0.0D0
        ENDIF
        RETURN
        END FUNCTION
