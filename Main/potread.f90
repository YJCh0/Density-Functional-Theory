        SUBROUTINE potreader(cntype, Zpsp, npoint, deltaG)

        USE pw_module,       ONLY : ntype, Gk, Vk
        USE pw_io_module,    ONLY : iopotcar

        IMPLICIT NONE

        INTEGER :: npoint
        INTEGER :: i
        REAL :: Zpsp
        REAL :: r_c
        REAL :: deltaG
        LOGICAL :: potcarext
        CHARACTER :: tmp1,tmp2,tmp3,tmp4,tmp5,tmp6,tmp7
        CHARACTER(LEN=3) :: cntype
        CHARACTER(LEN=10) :: fname
      
        WRITE(fname, *) "POTCAR_"//cntype
        INQUIRE(FILE=fname, EXIST=potcarext)
        IF(.NOT. potcarext) THEN
          WRITE(6,*) "NO POTCAR"
          STOP
        ENDIF

        OPEN(iopotcar, FILE = fname)
        READ(iopotcar, *) tmp1, tmp2, deltaG, npoint
        READ(iopotcar, *) tmp3, tmp4, tmp5, Zpsp
        READ(iopotcar, *) tmp6, tmp7, r_c
        ALLOCATE(Gk(npoint), Vk(npoint))
        DO i = 1, npoint
          READ(iopotcar, *) Gk(i), Vk(i)
        ENDDO
        CLOSE(iopotcar)

        RETURN

        END SUBROUTINE potreader
