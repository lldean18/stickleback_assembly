#!/bin/bash
# Laura Dean
# 3/12/26

# script to calculate GC content of each contig in a genome assembly

#SBATCH --job-name=calc_GC_content
#SBATCH --partition=defq
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --mem=10g
#SBATCH --time=4:00:00
#SBATCH --output=/gpfs01/home/mbzlld/code_and_scripts/slurm_out_scripts/slurm-%x-%j.out

# setup env
source $HOME/.bash_profile
conda activate seqkit

OUTDIR=/gpfs01/home/mbzlld/data/stickleback/assemblies/filtering_info
mkdir -p $OUTDIR
cd $OUTDIR

#ASSEMBLY=/gpfs01/home/mbzlld/data/stickleback/assemblies/flye/scad_1/assembly.fasta
#ASSEMBLY=/gpfs01/home/mbzlld/data/stickleback/assemblies/flye/duin_1/assembly.fasta
#ASSEMBLY=/gpfs01/home/mbzlld/data/stickleback/assemblies/flye/scad_2/assembly.fasta
ASSEMBLY=/gpfs01/home/mbzlld/data/stickleback/assemblies/flye/duin_2/assembly.fasta


# calculate the GC content of each contig
seqkit fx2tab \
--name \
--gc \
$ASSEMBLY > $(basename $(dirname ${ASSEMBLY}))_contig_gc.txt


# calculate the length of each contig
seqkit fx2tab \
--name \
--length \
$ASSEMBLY > $(basename $(dirname ${ASSEMBLY}))_contig_length.txt

# cleanup env
conda deactivate


