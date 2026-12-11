#!/bin/bash
#SBATCH -p  hpc-bio-bohr
#SBATCH --chdir=/home/alumno06/
#SBATCH -J reduc_nb
#SBATCH -o salida_%j.out
#SBATCH -e error_%j.err
#SBATCH --cpus-per-task=1

module load anaconda/2025.06

echo "=== EJECUCIÓN CON 10^7 ELEMENTOS ==="
ipython reduc-operation.ipynb 10000000

echo
echo "=== EJECUCIÓN CON 10^8 ELEMENTOS ==="
ipython reduc-operation.ipynb 100000000

module unload anaconda/2025.06

