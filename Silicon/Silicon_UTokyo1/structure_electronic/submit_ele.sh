start_time=`date +%s`

# --------------------------------calculation--------------------------------------------

for ecutwfc in 50;
do

echo $ecutwfc

for ecutrho in 200;
do

for k in 12;
do

for degauss in 0.005;
do

for conv_thr in 1e-9;
do

header=Si_ecutwfc_${ecutwfc}_ecutrho_${ecutrho}_kpoint_${k}_degauss_${degauss}_conv_thr_${conv_thr}

cat << EOF >> pw.scf_${filename}.in
&CONTROL
   calculation      = 'scf'
   tstress          = .true.
   tprnfor          = .true.
   outdir           = 'Si'
   prefix           = 'Si'
   pseudo_dir       = '/home/k0247/k024723/si/'
/
&SYSTEM
   ecutwfc          = $ecutwfc
   ecutrho          = $ecutrho
   occupations      = 'smearing'
   degauss          = $degauss
   smearing         = 'gaussian'
   ntyp             = 1
   nat              = 2
   ibrav            = 0
/
&ELECTRONS
   electron_maxstep = 300
   conv_thr         = ${conv_thr}
/
&IONS
/
&CELL
/

ATOMIC_SPECIES
Si 28.085 Si.pbesol-nl-kjpaw_psl.1.0.0.UPF

K_POINTS automatic
$k $k $k 0 0 0

CELL_PARAMETERS angstrom
0.00000000000000 2.71600000000000 2.71600000000000
2.71600000000000 0.00000000000000 2.71600000000000
2.71600000000000 2.71600000000000 0.00000000000000

ATOMIC_POSITIONS angstrom
Si 0.0000000000 0.0000000000 0.0000000000 
Si 1.3580000000 1.3580000000 1.3580000000 

EOF

pw.x < pw.scf_${filename}.in > pw.scf_${filename}.out

fermi=($(grep "Fermi" pw.scf_${filename}.out))
fermi=${fermi[-2]}
echo ${fermi}

cat << EOF > pw.bands_${filename}_GX.in
&CONTROL
   calculation      = 'bands'
   tstress          = .true.
   tprnfor          = .true.
   outdir           = 'Si'
   prefix           = 'Si'
   pseudo_dir       = '/home/k0247/k024723/si/'
/
&SYSTEM
   ecutwfc          = $ecutwfc
   ecutrho          = $ecutrho
   occupations      = 'smearing'
   degauss          = $degauss
   smearing         = 'gaussian'
   ntyp             = 1
   nat              = 2
   ibrav            = 0
   nbnd             = 16
/
&ELECTRONS
   electron_maxstep = 300
   conv_thr         = ${conv_thr}
/
&IONS
/
&CELL
/

ATOMIC_SPECIES
Si 28.085 Si.pbesol-nl-kjpaw_psl.1.0.0.UPF

K_POINTS crystal_b
2
0.0 0.0 0.0 99
0.5 0.5 0.0 0

CELL_PARAMETERS angstrom
0.00000000000000 2.71600000000000 2.71600000000000
2.71600000000000 0.00000000000000 2.71600000000000
2.71600000000000 2.71600000000000 0.00000000000000

ATOMIC_POSITIONS angstrom
Si 0.0000000000 0.0000000000 0.0000000000 
Si 1.3580000000 1.3580000000 1.3580000000 

EOF

pw.x < pw.bands_${filename}_GX.in > pw.bands_${filename}_GX.out

cat << EOF > bands_GX.in
&bands
  prefix = "Si",
  outdir = "./Si/",
  filband = "pw.bands_${filename}_GX.dat"
/

EOF

bands.x < bands_GX.in > bands_GX.out

cat << EOF > pw.bands_${filename}_GKX.in
&CONTROL
   calculation      = 'bands'
   tstress          = .true.
   tprnfor          = .true.
   outdir           = 'Si'
   prefix           = 'Si'
   pseudo_dir       = '/home/k0247/k024723/si/'
/
&SYSTEM
   ecutwfc          = $ecutwfc
   ecutrho          = $ecutrho
   occupations      = 'smearing'
   degauss          = $degauss
   smearing         = 'gaussian'
   ntyp             = 1
   nat              = 2
   ibrav            = 0
   nbnd             = 16
/
&ELECTRONS
   electron_maxstep = 300
   conv_thr         = ${conv_thr}
/
&IONS
/
&CELL
/

ATOMIC_SPECIES
Si 28.085 Si.pbesol-nl-kjpaw_psl.1.0.0.UPF

K_POINTS crystal_b
3
0.0 0.0 0.0 50
0.75 0.375 0.375 49
1.0 0.5 0.5 0

CELL_PARAMETERS angstrom
0.00000000000000 2.71600000000000 2.71600000000000
2.71600000000000 0.00000000000000 2.71600000000000
2.71600000000000 2.71600000000000 0.00000000000000

ATOMIC_POSITIONS angstrom
Si 0.0000000000 0.0000000000 0.0000000000 
Si 1.3580000000 1.3580000000 1.3580000000 

EOF

pw.x < pw.bands_${filename}_GKX.in > pw.bands_${filename}_GKX.out

cat << EOF > bands_GKX.in
&bands
  prefix = "Si",
  outdir = "./Si/",
  filband = "pw.bands_${filename}_GKX.dat"
/

EOF

bands.x < bands_GKX.in > bands_GKX.out

cat << EOF > pw.bands_${filename}_GL.in
&CONTROL
   calculation      = 'bands'
   tstress          = .true.
   tprnfor          = .true.
   outdir           = 'Si'
   prefix           = 'Si'
   pseudo_dir       = '/home/k0247/k024723/si/'
/
&SYSTEM
   ecutwfc          = $ecutwfc
   ecutrho          = $ecutrho
   occupations      = 'smearing'
   degauss          = $degauss
   smearing         = 'gaussian'
   ntyp             = 1
   nat              = 2
   ibrav            = 0
   nbnd             = 16
/
&ELECTRONS
   electron_maxstep = 300
   conv_thr         = ${conv_thr}
/
&IONS
/
&CELL
/

ATOMIC_SPECIES
Si 28.085 Si.pbesol-nl-kjpaw_psl.1.0.0.UPF

K_POINTS crystal_b
2
0.0 0.0 0.0 99
0.5 0.5 0.5 0

CELL_PARAMETERS angstrom
0.00000000000000 2.71600000000000 2.71600000000000
2.71600000000000 0.00000000000000 2.71600000000000
2.71600000000000 2.71600000000000 0.00000000000000

ATOMIC_POSITIONS angstrom
Si 0.0000000000 0.0000000000 0.0000000000 
Si 1.3580000000 1.3580000000 1.3580000000 

EOF

pw.x < pw.bands_${filename}_GL.in > pw.bands_${filename}_GL.out

cat << EOF > bands_GL.in
&bands
  prefix = "Si",
  outdir = "./Si/",
  filband = "pw.bands_${filename}_GL.dat"
/

EOF

bands.x < bands_GL.in > bands_GL.out

done

done

done

done

done
# --------------------------------calculation--------------------------------------------

end_time=`date +%s`
 
run_time=$((end_time - start_time))
 
echo $run_time