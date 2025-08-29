       SUBROUTINE pw_end()

       USE pw_io_module

       IMPLICIT NONE

       CLOSE(ioincar)
       CLOSE(iooutcar)

       IF(lgspace) CLOSE(iogspace)
       IF(lkinetic) CLOSE(iokinetic)
       IF(lvloc) CLOSE(iovloc)
       IF(lsort) CLOSE(iosort)
       IF(lspbox) CLOSE(iospbox)
       IF(lfftout) CLOSE(iofftout)
       IF(llocpot) CLOSE(iolocpot)
       IF(lkinout) CLOSE(iokinout)
       IF(lhamout) CLOSE(iohamout)
       IF(leigen) CLOSE(ioeigen)
       IF(lwavecar) CLOSE(iowavecar)

       END SUBROUTINE pw_end 
