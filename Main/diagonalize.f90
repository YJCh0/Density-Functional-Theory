       SUBROUTINE diagonalize()

       USE pw_module,        ONLY : H, W, num_G
       USE pw_io_module,     ONLY : iooutcar, ioeigen, leigen, &
                                    iowavecar, lwavecar

       IMPLICIT NONE

       INTEGER, PARAMETER :: LWMAX=100000
       INTEGER :: LDA
       INTEGER :: LWORK
       INTEGER :: ERCODE, ERR
       INTEGER :: i, j
       DOUBLE COMPLEX, ALLOCATABLE :: WORK(:)
       DOUBLE PRECISION, ALLOCATABLE :: RWORK(:)

       ALLOCATE(W(num_G))
       ALLOCATE(RWORK(3*num_G-2))

       LDA = num_G
       ALLOCATE(WORK(LWMAX))
       LWORK = -1
       CALL ZHEEV('V', 'U', num_G, H, LDA, W, WORK, LWORK, RWORK, ERCODE)
       LWORK = MIN(LWMAX, INT(WORK(1)))
       DEALLOCATE(WORK)
       ALLOCATE(WORK(LWORK))

       CALL ZHEEV('V', 'U', num_G, H, LDA, W, WORK, LWORK, RWORK, ERCODE)
       ERR = ERCODE
       IF (ERR .EQ. 0) THEN
         IF(leigen) WRITE(ioeigen, *) (W(i), i = 1, num_G)
         IF(lwavecar) THEN
           DO i = 1, num_G
             WRITE(iowavecar, *) (H(i, j), j = 1, num_G)
           ENDDO
         ENDIF
       ELSE
         WRITE(iooutcar, *)"WRONG", ERR
       ENDIF
       RETURN
       END SUBROUTINE diagonalize
