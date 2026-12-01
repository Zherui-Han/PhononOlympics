#!/bin/sh

ALMDIR=/home/k0247/k024723/code/alamode/_build

start_time=`date +%s`

# --------------------------------calculation--------------------------------------------
for ecutwfc in 50;
do

echo $ecutwfc

for ecutrho in 200;
do

for k in 2;
do

for degauss in 0.005;
do

for conv_thr in 1e-9;
do

for mag in 0.04;
do

for ancut in 13;
do

prefix=Si_ecutwfc_${ecutwfc}_ecutrho_${ecutrho}_kpoint_${k}_degauss_${degauss}_conv_thr_${conv_thr}_mag_${mag}

for thermo_k in 45;
do

cat << EOF > RTA_${prefix}_thermo_k_${thermo_k}_200_1000K.in
    &general
    PREFIX = ${prefix}_thermo_k_${thermo_k}_200_1000K
    MODE = RTA
    FCSXML = ${prefix}_cubic.xml
    MASS = 28.0855099896
    NKD = 1
    KD = Si 
    EMIN = 0
    EMAX = 550
    DELTA_E = 1
    TMIN = 200
    TMAX = 1000
    DT = 100
    /

    &analysis
    ISOTOPE = 1
    KAPPA_SPEC = 1
    /

    &cell
    1.8897261246257702
    0.00000000000000 2.71600000000000 2.71600000000000
    2.71600000000000 0.00000000000000 2.71600000000000
    2.71600000000000 2.71600000000000 0.00000000000000
    /

    &kpoint
    2
    ${thermo_k} ${thermo_k} ${thermo_k}
    /

EOF

srun -n 16 -c 64 ${ALMDIR}/anphon/anphon RTA_${prefix}_thermo_k_${thermo_k}_200_1000K.in > RTA_${prefix}_thermo_k_${thermo_k}_200_1000K.out


done

done

done

done

done

done

done

done
# --------------------------------calculation--------------------------------------------

end_time=`date +%s`

run_time=$((end_time - start_time))

echo $run_time