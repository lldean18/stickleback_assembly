#!/bin/bash
# Laura Dean
# 27/11/26

# script for assembling a genome with flye

#SBATCH --partition=defq
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=96
#SBATCH --mem=361g
#SBATCH --time=24:00:00
#SBATCH --job-name=stickleback_flye_assembly2
#SBATCH --output=/gpfs01/home/mbzlld/code_and_scripts/slurm_out_scripts/slurm-%x-%j.out
#SBATCH --array=1-2

# setup env
source $HOME/.bash_profile
#conda create --name flye2.9.6 bioconda::flye -y
conda activate flye2.9.6

INDIVIDUAL=$(sed -n "${SLURM_ARRAY_TASK_ID}p" ~/code_and_scripts/config_files/stickleback_basecalling_array_config.txt)

# attempt 1 was run with the --nano-hq read input flag and --iterations 5 flag
# attempt 2 was run with the --nano-raw read input flag and the --iterations 5 flag and added flag --genome-size 460m
# attempt 3 was run with the --nano-raw read input flag and no iterations or genome-size flag
ATTEMPT=3
READS=~/data/stickleback/assemblies/basecalls/${INDIVIDUAL}_SUP.fastq.gz
OUTDIR=~/data/stickleback/assemblies/flye/${INDIVIDUAL}_$ATTEMPT


mkdir -p $OUTDIR
cd $OUTDIR


# assemble your genome from fastq files (using all pass and fail reads)
flye \
--threads $SLURM_CPUS_PER_TASK \
-o $OUTDIR \
--nano-raw $READS

# deactivate the conda environment
conda deactivate

