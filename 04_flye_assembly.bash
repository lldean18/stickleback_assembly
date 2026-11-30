#!/bin/bash
# Laura Dean
# 27/11/26

# script for assembling a genome with flye

#SBATCH --partition=hmemq
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=96
#SBATCH --mem=1495g
#SBATCH --time=168:00:00
#SBATCH --job-name=stickleback_flye_assembly
#SBATCH --output=/gpfs01/home/mbzlld/code_and_scripts/slurm_out_scripts/slurm-%x-%j.out
#SBATCH --array=1-2

# setup env
source $HOME/.bash_profile
#conda create --name flye2.9.6 bioconda::flye -y
conda activate flye2.9.6

INDIVIDUAL=$(sed -n "${SLURM_ARRAY_TASK_ID}p" ~/code_and_scripts/config_files/stickleback_basecalling_array_config.txt)

ATTEMPT=1
READS=~/data/stickleback/assemblies/basecalls/${INDIVIDUAL}_SUP.fastq.gz
OUTDIR=~/data/stickleback/assemblies/flye/${INDIVIDUAL}_$ATTEMPT


mkdir -p $OUTDIR
cd $OUTDIR


# assemble your genome from fastq files (using all pass and fail reads)
flye \
--threads 96 \
--iterations 5 \
-o $OUTDIR \
--nano-hq $READS

# deactivate the conda environment
conda deactivate

