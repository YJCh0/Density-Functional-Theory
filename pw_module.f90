       MODULE pw_module

       IMPLICIT NONE
       SAVE

!===== CELL INFORMATION
       INTEGER :: natom
       INTEGER :: ntype
       INTEGER, ALLOCATABLE :: natype(:)
       REAL :: a(3,3)
       REAL :: vol
       REAL, ALLOCATABLE :: apos(:,:), dapos(:,:)
       REAL :: Ecut_Har
       CHARACTER(LEN=3), ALLOCATABLE :: cntype(:)
       
!===== G-SPACE
       INTEGER :: num_G, num_G2
       INTEGER :: lmax, mmax, nmax
       INTEGER :: N1, N2, N3, N
       REAL :: b(3,3)
       REAL, ALLOCATABLE :: Gsize(:)
       INTEGER, ALLOCATABLE :: GvecN(:,:)
       INTEGER, ALLOCATABLE :: Gidx(:,:,:)

!===== Structure Factor
       DOUBLE COMPLEX, ALLOCATABLE :: strf(:,:)

!===== Fourier-Transform Pseudopotential
       DOUBLE COMPLEX, ALLOCATABLE :: GBox(:,:,:), RBox(:,:,:)

!===== Kinetic Energy
       DOUBLE COMPLEX, ALLOCATABLE :: Ek(:)

!===== Local Potential
       DOUBLE COMPLEX, ALLOCATABLE :: Vl(:,:), Vloc(:)
       REAL, ALLOCATABLE :: Gk(:), Vk(:)

!===== Hamiltonian
       DOUBLE COMPLEX, ALLOCATABLE :: H(:,:)       
       DOUBLE PRECISION, ALLOCATABLE :: W(:)

       END MODULE pw_module
