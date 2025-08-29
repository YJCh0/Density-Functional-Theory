        SUBROUTINE read_input()

        USE pw_module, ONLY : ntype, natom, natype, a, b, Ecut_Har, Vol, apos, dapos, cntype
        USE pw_constant, ONLY : eV2Har, Ang2Bohr, pi
        USE pw_io_module, ONLY : ioincar, iooutcar

        IMPLICIT NONE
        INTEGER :: i, j
        REAL :: a_cross_b(3) !real space vectors
        REAL :: Ecut_eV !Energy cutoff
        CHARACTER(LEN=3) :: lattice_unit
        
        READ(ioincar, *)
        READ(ioincar, *) Ecut_eV
        Ecut_Har = Ecut_eV * eV2Har
        READ(ioincar, *)
        DO i = 1, 3
          READ(ioincar, *) (a(i, j), j = 1, 3)
        ENDDO
        a = a*Ang2Bohr
        WRITE(iooutcar, *) "The input energy cutoff in eV", Ecut_eV
        WRITE(iooutcar, *) "The input energy cutoff in Ha", Ecut_Har
        WRITE(iooutcar, *)
        WRITE(iooutcar, *) "lattice vector in Cartesian Coordinate &
                        [Bohr radius]"
        DO i = 1, 3
          WRITE(iooutcar, *)(a(i, j), j = 1, 3)
        ENDDO
        WRITE(iooutcar, *)
!========================================
! Calculating the Volume of the unit cell
!========================================
        CALL cross(a(1, :), a(2, :), a_cross_b(:))
        CALL dot(a_cross_b(:), a(3, :), Vol)

        WRITE(iooutcar, *)  "The Volume is:  ",Vol,"Bohr radius^3"
        WRITE(iooutcar, *)
!==============================================================
! Transform the lattice vectors into reciprocal lattice vectors
!==============================================================
        CALL cross(a(2, :), a(3, :), b(1, :))
        b(1, :) = 2.0d0 * pi / Vol * b(1, :)
        CALL cross(a(3, :), a(1, :), b(2, :))
        b(2, :) = 2.0d0 * pi / Vol * b(2, :)
        CALL cross(a(1, :), a(2, :), b(3, :))
        b(3, :) = 2.0d0 * pi / Vol * b(3, :)

        WRITE(iooutcar, *) "reciprocal lattice vector [Bohr radius^-1]"
        DO i = 1, 3
          WRITE(iooutcar, *) (b(i, j), j = 1, 3)
        ENDDO
        READ(ioincar, *) ntype
        ALLOCATE(natype(ntype))
        ALLOCATE(cntype(ntype))
        READ(ioincar, *) (cntype(i), i = 1, ntype)
        READ(ioincar, *) (natype(i), i = 1, ntype)
        natom = SUM(natype)
        ALLOCATE(apos(natom,3), dapos(natom,3))
!========================================================
! Change the coordinate from atomic to crystal coordinate
!========================================================
        READ(ioincar, *)
        READ(ioincar, *) lattice_unit
        IF (lattice_unit .EQ. "Cry") THEN
          WRITE(iooutcar, *)
          WRITE(iooutcar, *) "Input is Crystal Unit"
          DO i = 1, natom
            READ(ioincar, *) (dapos(i, j), j = 1, 3)
            WRITE(iooutcar, *) (dapos(i, j), j = 1, 3)
          ENDDO
        ELSEIF (lattice_unit .EQ. "Ang") THEN
          WRITE(iooutcar, *)
          WRITE(iooutcar, *) "Converting Angstrom Unit to Crystal Unit"
          DO i = 1, natom
            READ(ioincar, *) (apos(i, j), j = 1, 3)
            apos(i,:) = apos(i,:)*Ang2Bohr
            CALL dot(apos(i, :), b(1, :), dapos(i,1))
            CALL dot(apos(i, :), b(2, :), dapos(i,2))
            CALL dot(apos(i, :), b(3, :), dapos(i,3))
            dapos(i, :) = dapos(i, :) / (2.0d0 * pi)
            WRITE(iooutcar, *) (dapos(i, j), j = 1, 3)
          ENDDO
        ELSE
          WRITE(iooutcar,*) "ERROR"
        ENDIF
        RETURN
        END SUBROUTINE read_input
