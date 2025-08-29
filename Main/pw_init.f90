       SUBROUTINE pw_init()

       USE pw_io_module

       IMPLICIT NONE

       LOGICAL :: incarext

       INQUIRE(FILE="INCAR", EXIST=incarext)
       IF(.NOT. incarext) THEN
         WRITE(6,*) "NO INCAR"
         STOP
       ENDIF

       OPEN(ioincar, FILE="INCAR")
       OPEN(iooutcar, FILE="OUTCAR")

       IF(lgspace) OPEN(iogspace, FILE="GSPCAR")
       IF(lkinetic) OPEN(iokinetic, FILE="KINCAR")
       IF(lvloc) OPEN(iovloc, FILE="VLOCAR")
       IF(lsort) OPEN(iosort, FILE="SORTCAR")
       IF(lspbox) OPEN(iospbox, FILE="SP2BOX")
       IF(lfftout) OPEN(iofftout, FILE="FFTOUT")
       IF(llocpot) OPEN(iolocpot, FILE="LOCPOT")
       IF(lkinout) OPEN(iokinout, FILE="KINOUT")
       IF(lhamout) OPEN(iohamout, FILE="HAMOUT")
       IF(leigen) OPEN(ioeigen, FILE="EIGVAL")
       IF(lwavecar) OPEN(iowavecar, FILE="WAVECAR", FORM="UNFORMATTED")

       END SUBROUTINE pw_init 
