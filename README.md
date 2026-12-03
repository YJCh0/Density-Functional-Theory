# Plane-Wave Density Functional Theory (Fortran 90)

A plane-wave electronic-structure code written from scratch in Fortran 90. It
builds the Kohn–Sham Hamiltonian of a periodic system in a plane-wave basis and
diagonalises it, using FFTW for real/reciprocal-space transforms and LAPACK for
the eigenvalue problem (both through Intel MKL).

Input and output follow VASP conventions (`INCAR`, `POTCAR`, `OUTCAR`,
`LOCPOT`, `WAVECAR`), so the files feel familiar to anyone who has used VASP.

---

## Theory

The code works in Hartree atomic units internally. Inputs are given in eV
and Å and are converted on reading.

**Basis.** Wavefunctions are expanded in plane waves $e^{i\mathbf{G}\cdot\mathbf{r}}$
on the reciprocal lattice
$\mathbf{G} = l\,\mathbf{b}_1 + m\,\mathbf{b}_2 + n\,\mathbf{b}_3$, with
$\mathbf{b}_i = 2\pi\,(\mathbf{a}_j \times \mathbf{a}_k)/\Omega$.
Two G-spheres are generated:

| Sphere | Radius | Used for |
|---|---|---|
| Basis sphere | $\lvert\mathbf{G}\rvert \le G_{\max} = \sqrt{2E_{\text{cut}}}$ | wavefunction basis (size `num_G`) |
| Density sphere | $\lvert\mathbf{G}\rvert \le 2G_{\max}$ | potential components $V(\mathbf{G}-\mathbf{G}')$ (size `num_G2`) |

G-vectors are sorted by length (heapsort), so the first `num_G` entries of the
density sphere are exactly the basis sphere.

**Hamiltonian** (Γ point):

$$
H_{\mathbf{G}\mathbf{G}'} = \tfrac{1}{2}\lvert\mathbf{G}\rvert^2\,\delta_{\mathbf{G}\mathbf{G}'}
+ V_{\text{loc}}(\mathbf{G}-\mathbf{G}')
$$

**Local potential.** For each species $s$, a radial pseudopotential $v_s(|\mathbf{G}|)$
is read from `POTCAR_<element>` and linearly interpolated. It is combined with the
structure factor

$$
S_a(\mathbf{G}) = e^{\,2\pi i\,\mathbf{G}\cdot\boldsymbol{\tau}_a}
\qquad\Rightarrow\qquad
V_{\text{loc}}(\mathbf{G}) = \frac{1}{\Omega}\sum_{s}\, v_s(\lvert\mathbf{G}\rvert)\sum_{a\in s} S_a(\mathbf{G}),
$$

where $\boldsymbol{\tau}_a$ are atomic positions in crystal (fractional) coordinates.

**Diagonalisation.** The Hermitian matrix $H$ (`num_G × num_G`) is diagonalised
with LAPACK `ZHEEV`, giving the eigenvalues and plane-wave coefficients of the
eigenstates.

**Real-space potential (optional).** The local potential can be mapped from the
G-sphere onto an FFT box ($N_i = 2\,l_{\max}+1$) and transformed to real space with
FFTW `dfftw_plan_dft_3d`, for visualisation as a `LOCPOT`-style grid.

---

## Program flow

`pw_main.f90` runs these steps in order and writes the CPU time of each to
`OUTCAR`:

1. `pw_init` – check for `INCAR` and open the output files
2. `read_input` – read the cutoff, lattice and atoms; compute volume and reciprocal lattice
3. `gspace` + `sort` – generate and sort the G-vectors and build the `(l,m,n) → index` map
4. `structral_factor`, `local_pp`, `v_local` – build $V_{\text{loc}}(\mathbf{G})$
5. `sphere2box` + `fft` – *(optional, `lfft`)* move the potential to real space
6. `kinetic` – kinetic energies $\tfrac12|\mathbf{G}|^2$
7. `hamiltonian` – assemble $H_{\mathbf{G}\mathbf{G}'}$ (upper triangle)
8. `diagonalize` – `ZHEEV`, then write eigenvalues and eigenvectors
9. `pw_end` – close all files

---

## Repository layout

```
Main/
├── pw_main.f90            Main program (driver)
├── pw_module.f90          Shared data: lattice, G-vectors, potentials, H, eigenvalues
├── pw_constant.f90        Physical constants and unit conversions (eV→Ha, Å→Bohr)
├── pw_io_module.f90       File unit numbers and output on/off switches
├── pw_init.f90, pw_end.f90   Open / close files
├── read_input.f90         INCAR parser, reciprocal lattice, Å → crystal conversion
├── math_util.f90          norm, dot, cross
├── gspace.f90, sort.f90   G-sphere generation and sorting by |G|
├── structral_factor.f90   Structure factors
├── potread.f90, potG.f90  POTCAR reader and linear interpolation of v(G)
├── local_pp.f90, v_local.f90   Per-species and total local potential
├── sphere2box.f90, fft.f90     G-sphere → FFT box → real space (FFTW)
├── kinetic.f90, hamiltonian.f90, diagonalize.f90
├── hartree_potential.f90, denreader.f90   Hartree term (work in progress, not built)
├── POTCARmaker.f90        Stand-alone tool that generates POTCAR_<element>
├── LOCPOTmaker.f90        Stand-alone tool that writes a VASP-style LOCPOT header
├── POTCAR_Au, POTCAR_Cu, POTCAR_Al   Example pseudopotential tables
├── INCAR                  Example input (Au, Cu, Al in a 10 Å cubic cell)
└── Makefile
```

---

## Requirements

- **Intel Fortran compiler (`ifort`).** The code uses Intel extensions:
  variable format expressions (`<num_G>`) and `I` edit descriptors without a width.
- **Intel MKL.** This provides LAPACK/BLAS and the FFTW3 interface (`-lfftw3xc_intel`).

The `MKLLIB` and `FFTLIB` paths in the `Makefile` point to an MKL 2017
installation. Edit them to match your system, e.g. using `$MKLROOT`:

```make
MKLLIB=-L$(MKLROOT)/lib/intel64 -lmkl_lapack95_lp64 -lmkl_blas95_lp64 \
       -lmkl_intel_lp64 -lmkl_intel_thread -lmkl_core -liomp5 -lpthread -lm
FFTLIB=-L$(MKLROOT)/lib/intel64 -lfftw3xc_intel
```

## Build

```bash
cd Main
make          # compiles the modules and subroutines, then links planewave.x
make clean    # removes *.o, *.x, *.mod
```

## Run

Run the program from a directory that contains `INCAR` and one
`POTCAR_<element>` file for every species listed in `INCAR`:

```bash
./planewave.x
```

---

## Input: `INCAR`

`INCAR` is read line by line, so the layout must be kept exactly as shown.
The header lines are skipped but must be present.

```
Ecut [eV]                       ← header
200                             ← plane-wave energy cutoff (eV)
Lattice Vectors [Angstrom]      ← header
10.0  0.0  0.0                  ← a1 (Å)
 0.0 10.0  0.0                  ← a2 (Å)
 0.0  0.0 10.0                  ← a3 (Å)
3                               ← number of species
Au Cu Al                        ← element symbols (≤ 3 characters; match POTCAR_<symbol>)
1 1 1                           ← number of atoms of each species
Atomic Positions (Angstrom or Crystal unit)   ← header
Ang                             ← "Ang" (Cartesian Å) or "Cry" (fractional)
5.0 5.0 5.0   Au                ← one line per atom, grouped by species in the order above
0.0 0.0 0.0   Cu
2.5 2.5 2.5   Al
```

## Input: `POTCAR_<element>`

This is a table of the radial local pseudopotential in reciprocal space, $v(G)$:

```
 Delta G=  0.05   1000          ← grid spacing ΔG (Bohr⁻¹) and number of points
 Pseudo Atom Nuber=   11.0      ← valence charge Z
 Radius Cutoff=   2.4           ← core radius r_c (Bohr)
  0.05   -249.548               ← G   v(G)
  0.10   -248.983
  ...
```

`POTCARmaker.f90` generates these tables by numerically Fourier-transforming a
real-space model potential:

$$
v(G) = 4\pi\int_0^{\infty} r^2\,\frac{\sin(Gr)}{Gr}\,V(r)\,dr,
\qquad
V(r) = \begin{cases} -Z\left[\cos\!\left(\dfrac{\pi r}{r_c}\right) + 1\right] & r \le r_c \\[4pt] 0 & r > r_c \end{cases}
$$

To make a table for another element, set `Zpsp`, `r_c` and `cntype` at the top
of `POTCARmaker.f90`, compile it on its own, and run it.

---

## Output

`OUTCAR` is always written. It contains the cutoff, lattice and reciprocal
vectors, the cell volume, G-sphere sizes and the timing of every step.

All other outputs are switched on by setting the matching flag to `.TRUE.` in
`pw_io_module.f90` and recompiling:

| Flag | File | Contents |
|---|---|---|
| `lgspace` | `GSPCAR` | G-vectors `(l, m, n)`, index and \|G\| |
| `lsort` | `SORTCAR` | G-vectors after sorting by \|G\| |
| `lvloc` | `VLOCAR` | $V_{\text{loc}}(\mathbf{G})$ on the density sphere |
| `lhamout` | `HAMOUT` | Hamiltonian matrix |
| `leigen` | `EIGVAL` | Eigenvalues (Hartree) |
| `lwavecar` | `WAVECAR` | Eigenvector coefficients |
| `lfftout`, `llocpot` | `fort.80`, `fort.81` | Real-space local potential (needs `lfft = .TRUE.` in `pw_main.f90`) |

> **Note:** `fft.f90` currently writes to units 80/81 (and `sphere2box.f90` to unit 70), so these
> grids appear as `fort.80`/`fort.81` rather than in the `FFTOUT`/`LOCPOT` files that `pw_init` opens.

`LOCPOTmaker.f90` writes a VASP-style `LOCPOT_header` from `INCAR`. Combine it
with the real-space grid to view the potential in VESTA.

---

## Current scope and roadmap

The current version solves the single-particle problem
$\left[-\tfrac12\nabla^2 + V_{\text{loc}}\right]\psi = \varepsilon\psi$ at the Γ point
for a given set of local pseudopotentials. Planned next steps:

- [ ] Hartree potential from the electron density (`hartree_potential.f90`, in progress)
- [ ] Exchange–correlation potential (LDA)
- [ ] Self-consistent field loop with density mixing
- [ ] k-point sampling beyond Γ
- [ ] Non-local (Kleinman–Bylander) pseudopotentials
- [ ] Iterative eigensolver (e.g. Davidson) for larger bases
- [ ] Portable build with `gfortran` + OpenBLAS/FFTW

---

## Author

**Youngjun Cho** – [github.com/YJCh0](https://github.com/YJCh0)
