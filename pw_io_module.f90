       MODULE pw_io_module

       IMPLICIT NONE
       SAVE

       INTEGER, PARAMETER :: ioincar = 200
       INTEGER, PARAMETER :: iooutcar = 201
       INTEGER, PARAMETER :: iopotcar = 202

       INTEGER, PARAMETER :: iogspace = 203
       INTEGER, PARAMETER :: iokinetic = 204
       INTEGER, PARAMETER :: iovloc = 206
       INTEGER, PARAMETER :: iosort = 207
       INTEGER, PARAMETER :: iospbox = 208

       INTEGER, PARAMETER :: iofftout = 209
       INTEGER, PARAMETER :: iolocpot = 210
       INTEGER, PARAMETER :: iokinout = 211
       INTEGER, PARAMETER :: iohamout = 212
       INTEGER, PARAMETER :: ioeigen = 213
       INTEGER, PARAMETER :: iowavecar = 214

       LOGICAL :: lgspace = .FALSE.
       LOGICAL :: lkinetic = .FALSE.
       LOGICAL :: lvloc = .FALSE.
       LOGICAL :: lsort = .FALSE.
!===== FFT
       LOGICAL :: lspbox = .FALSE.
       LOGICAL :: lfftout = .FALSE.
       LOGICAL :: llocpot = .FALSE.
!===== KINETIC
       LOGICAL :: lkinout = .FALSE.
!===== Hamiltonian
       LOGICAL :: lhamout = .FALSE.
!===== DIAGONALIZATION
       LOGICAL :: leigen = .FALSE.
       LOGICAL :: lwavecar = .FALSE.

       END MODULE pw_io_module
