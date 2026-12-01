#!/bin/bash
NP=128

cp POSCAR POSCARcell

mkdir init_job
cp INCAR_init  ./init_job/INCAR
cp 4TH.SPOSCAR ./init_job/POSCAR
cp KPOINTS POTCAR ./init_job
cd init_job
mpirun -np $NP vasp_gam 
cd ..

cp ./init_job/WAVECAR ./
cp ./init_job/CHGCAR  ./
cp INCAR_disp INCAR

for i in 4TH.POSCAR.*;do
  s=$(echo $i|cut -d"." -f3)
  d=job-$s
  mkdir $d
  cp $i POSCAR
  mpirun -np $NP vasp_gam
  mv $i $d
  mv OUTCAR vasprun.xml output $d
done
