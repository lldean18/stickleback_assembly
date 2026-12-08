#!/bin/bash
# Laura Dean
# 4/12/26

# script to run BUSCO to check an assembly for conserved gene completeness

#SBATCH --partition=defq
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=16
#SBATCH --mem=30g
#SBATCH --time=12:00:00
#SBATCH --job-name=busco
#SBATCH --output=/gpfs01/home/mbzlld/code_and_scripts/slurm_out_scripts/slurm-%x-%j.out
#SBATCH --array=1-2

# SETUP ENV
source $HOME/.bash_profile
# install the latest version of busco
#conda create --name busco6.1.0 -c conda-forge -c bioconda busco=6.1.0
conda activate busco6.1.0

OUTDIR=/gpfs01/home/mbzlld/data/stickleback/assemblies/busco
mkdir -p $OUTDIR
cd $OUTDIR

INDIVIDUAL=$(sed -n "${SLURM_ARRAY_TASK_ID}p" ~/code_and_scripts/config_files/stickleback_basecalling_array_config.txt)
ATTEMPT=2
#ASSEMBLY=/gpfs01/home/mbzlld/data/stickleback/assemblies/flye/${INDIVIDUAL}_${ATTEMPT}/assembly.fasta
ASSEMBLY=/gpfs01/home/mbzlld/data/stickleback/assemblies/flye/${INDIVIDUAL}_${ATTEMPT}/${INDIVIDUAL}_${ATTEMPT}.fasta
LINEAGE_DATASET=actinopterygii_odb12.2

# run busco
# --in : input assembly in fasta format
# --lineage_dataset nearest class in the busco database for your species
# --mode specify you are working on a genome assembly
# --out name the output files (busco will create a dfolder with this name)
# --out_path specify the path to your desired output directory
# --cpu specify number of cores to use
busco \
--in $ASSEMBLY \
--lineage_dataset $LINEAGE_DATASET \
--offline \
--mode genome \
--out ${INDIVIDUAL}_${ATTEMPT}_buscos \
--out_path ./ \
--cpu $SLURM_CPUS_PER_TASK \
-f \
--download_path ~/busco_downloads

# cleanup env
conda deactivate

