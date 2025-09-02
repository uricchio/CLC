#!/bin/bash     
#SBATCH -N 1 # nodes requested
#SBATCH -n 1 # tasks requested
#SBATCH -c 4 # cores requested
#SBATCH --mem=8000 # memory in Mb
#SBATCH --array=1-50
#SBATCH -t 48:00:00 # time
#SBATCH -o outfile # send stdout to outfile
#SBATCH -e errfile # send stderr to errfile

if [[ -v SLURM_ARRAY_TASK_ID ]];
then
   echo $SLURM_ARRAY_TASK_ID; simID=$SLURM_ARRAY_TASK_ID
else
   simID=20
fi

delta=${simID}/10;
et=0.0;

/cluster/tufts/uricchiolab/software/build/slim -d QTL_cov=$1  -d eta=${et} -d simID=${simID} -d delta=${delta} simPleioLifeHetAsym.slim


