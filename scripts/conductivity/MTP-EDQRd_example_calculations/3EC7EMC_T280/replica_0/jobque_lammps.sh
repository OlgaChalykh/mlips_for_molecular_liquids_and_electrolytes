#!/bin/bash   
#SBATCH -J ECEMC-lammps #name of job
#SBATCH -N 1 #number of nodes
#SBATCH -n 16 #number of cores
#SBATCH -o %x.e%j #out file path
#SBATCH -e %x.e%j.err #err file path
#SBATCH -t 72:00:00
#SBATCH -p MMM,MMM_mad
# #SBATCH --mem 112880
# #SBATCH --exclusive
#SBATCH -x node-mmm[12-15,20-23]

module purge
module load Compiler/GNU/8.3.1 Compiler/Intel/20u4 Compiler/LLVM/6.0.1
ulimit -s unlimited
OMP_NUM_THREADS=1

mpirun -n 16 /home/m.polovinkin/mlip-secret/lammps_interface/lmp_mpi -in lammps.txt
