#!/bin/bash

#SBATCH -p hpc-bio-mendel
#SBATCH --chdir=/home/alumno11/LAB_3/lab-git
#SBATCH -J CutFiles-%u.sh
#SBATCH --cpus-per-task=1
#SBATCH --ntasks 4


echo

echo "Script para cortar los 4 ficheros a la vez"

./file-cut.sh Sample1.fastq &

./file-cut.sh Sample2.fastq &

./file-cut.sh Sample3.fastq &

./file-cut.sh Sample4.fastq &

wait
