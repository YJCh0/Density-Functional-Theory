       SUBROUTINE denreader(Gk, rhoG, npoint, deltaG)
! This routine reads the POTCAR file
       CHARACTER atmp,btmp
       DIMENSION Gk(npoint),rhoG(npoint)

       IF (npoint .EQ. 1) THEN
         OPEN(206, FILE='POTCAR')
         READ(206,*) atmp, btmp, deltaG, npoint
         CLOSE(206)
         RETURN
       ENDIF
       OPEN(206, FILE='POTCAR')
       READ(206, *) atmp, btmp, deltaG, npoint
       DO i=1, npoint
         READ(206, *)
       ENDDO
       READ(206, *)
       DO i=1, npoint
         READ(206, *) Gk(i), rhoG(i)
       ENDDO
       CLOSE(206)
       RETURN
       END
