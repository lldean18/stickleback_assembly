#!/bin/bash
# Laura Dean
# 3/12/26

# script to classify contigs using kraken2

#SBATCH --job-name=kraken_classify
#SBATCH --partition=hmemq
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=32
#SBATCH --mem=361g
#SBATCH --time=48:00:00
#SBATCH --output=/gpfs01/home/mbzlld/code_and_scripts/slurm_out_scripts/slurm-%x-%j.out

# setup env
source $HOME/.bash_profile
#conda create --name kraken2 bioconda::kraken2
conda activate kraken2

OUTDIR=/gpfs01/home/mbzlld/data/stickleback/assemblies/filtering_info/kraken2
mkdir -p $OUTDIR
cd $OUTDIR

#DBNAME=/share/deepseq/matt/Ctenella/kraken_core
DBNAME=/gpfs01/home/mbzlld/data/databases/core_nt

#ASSEMBLY=/gpfs01/home/mbzlld/data/stickleback/assemblies/flye/duin_2/assembly.fasta
ASSEMBLY=/gpfs01/home/mbzlld/data/stickleback/assemblies/flye/scad_2/assembly.fasta

echo "running k2 to classify the contigs in the assembly $ASSEMBLY"

# Classify the reads with the K2 wrapper
k2 classify \
--db $DBNAME \
--threads $SLURM_CPUS_PER_TASK \
--memory-mapping \
--classified-out $(basename $(dirname ${ASSEMBLY}))_classified.fasta \
--unclassified-out $(basename $(dirname ${ASSEMBLY}))_unclassified.fasta \
--use-names \
--report $(basename $(dirname ${ASSEMBLY}))_k2_report \
--output $(basename $(dirname ${ASSEMBLY}))_k2_output \
--log $(basename $(dirname ${ASSEMBLY}))_k2_log \
$ASSEMBLY

echo "running braken to calculate abundances for $ASSEMBLY"

# calculate abundances for plotting with bracken
bracken \
-d $DBNAME \
-i $(basename $(dirname ${ASSEMBLY}))_k2_report \
-o $(basename $(dirname ${ASSEMBLY})).bracken.out \
-w $(basename $(dirname ${ASSEMBLY})).breport

# then use the .breport file in the shiny app here to make the plot: https://fbreitwieser.shinyapps.io/pavian/

# extract the info on classifications for R plotting
cut -f1-4 $(basename $(dirname ${ASSEMBLY}))_k2_output > $(basename $(dirname ${ASSEMBLY}))_classifications.tsv



