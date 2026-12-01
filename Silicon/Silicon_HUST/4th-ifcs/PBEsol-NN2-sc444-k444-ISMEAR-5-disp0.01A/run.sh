#!/bin/bash
NP=128

ulimit -s unlimited


cp POSCAR POSCARcell

mkdir init_job
cp INCAR_init  ./init_job/INCAR
cp 4TH.SPOSCAR ./init_job/POSCAR
cp KPOINTS POTCAR ./init_job
cd init_job
   module load intel/2017
   module load vasp/6.1.1-constr
   mpirun -np $NP vasp_std
cd ..

cp ./init_job/WAVECAR ./
cp ./init_job/CHGCAR  ./
cp INCAR_disp INCAR

for i in 4TH.POSCAR.*;do
  s=$(echo $i|cut -d"." -f3)
  d=job-$s
  mkdir $d
  cp $i POSCAR
   
   ulimit -s unlimited

   module load intel/2017
   module load vasp/6.1.1-constr
   mpirun -np $NP vasp_std

  mv $i $d
  mv OUTCAR vasprun.xml output $d
done

