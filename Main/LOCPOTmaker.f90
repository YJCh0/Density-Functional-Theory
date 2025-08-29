        PROGRAM LOCPOTmaker

        IMPLICIT NONE

        INTEGER :: i, j
        INTEGER :: ntype, natom
        INTEGER, ALLOCATABLE :: natype(:)
        DOUBLE PRECISION :: a1(3), a2(3), a3(3)
        DOUBLE PRECISION :: multiplier
        DOUBLE PRECISION, ALLOCATABLE :: dapos(:,:)
        CHARACTER(LEN=3) :: lattice_unit
        CHARACTER(LEN=3), ALLOCATABLE :: cntype(:)

        OPEN(10, FILE="INCAR")
        OPEN(15, FILE="LOCPOT_header")
        READ(10,*)
        READ(10,*)
        READ(10,*)
        READ(10,*) (a1(i), i = 1, 3)
        READ(10,*) (a2(i), i = 1, 3)
        READ(10,*) (a3(i), i = 1, 3)
        READ(10,*) ntype
        ALLOCATE(cntype(ntype), natype(ntype))
        READ(10,*) (cntype(i), i = 1, ntype)
        READ(10,*) (natype(i), i = 1, ntype)
        READ(10,*)
        READ(10,*) lattice_unit

        natom = SUM(natype)

        ALLOCATE(dapos(natom,3))

        DO i = 1, natom
          READ(10,*) (dapos(i,j), j=1, 3)
        ENDDO

        WRITE(15,*) "LOCPOT"
        multiplier = 1.0D0
        WRITE(15,100) multiplier
100     FORMAT(2X F12.9)
        WRITE(15,110) a1
        WRITE(15,110) a2
        WRITE(15,110) a3

        WRITE(15,*) cntype
        WRITE(15,*) natype

        IF(lattice_unit .EQ. "Ang") THEN
          WRITE(15,*) "Cartesian"
        ELSEIF(lattice_unit .EQ. "Cry") THEN
          WRITE(15,*) "Crystal"
        ENDIF

        DO i = 1, natom
          WRITE(15,110) (dapos(i,j), j = 1, 3)
110       FORMAT(3(2X F12.9))
        ENDDO

        WRITE(15,*)
        CLOSE(10)
        CLOSE(15)
        STOP
        END PROGRAM
