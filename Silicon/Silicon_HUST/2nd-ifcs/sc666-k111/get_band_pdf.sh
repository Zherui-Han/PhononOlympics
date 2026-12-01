#!bin/bash
phonopy -f ./disp-*/vasprun.xml
phonopy -c POSCARcell band.conf -p -s
phonopy-bandplot --gnuplot > phonon.dat
