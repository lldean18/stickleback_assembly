#!/bin/bash
# Laura Dean
# 30/12/26

# script to map short reads to the stickleback assemblies for polishing

#SBATCH --job-name=map_stickle_short_reads
#SBATCH --partition=defq
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=64
#SBATCH --mem=200g
#SBATCH --time=160:00:00
#SBATCH --output=/gpfs01/home/mbzlld/code_and_scripts/slurm_out_scripts/slurm-%x-%j.out
#SBATCH --array=1-2

# setup env
source $HOME/.bash_profile
conda activate minimap2

INDIVIDUAL=$(sed -n "${SLURM_ARRAY_TASK_ID}p" ~/code_and_scripts/config_files/stickleback_basecalling_array_config.txt)

[[ "$INDIVIDUAL" == "scad" ]] && READS_FWD="/gpfs01/home/mbzlld/data/stickleback/assemblies/hicovinds_fqs/Uist22703_R1.fastq.gz"
[[ "$INDIVIDUAL" == "scad" ]] && READS_REV="/gpfs01/home/mbzlld/data/stickleback/assemblies/hicovinds_fqs/Uist22703_R2.fastq.gz"
[[ "$INDIVIDUAL" == "duin" ]] && READS_FWD="/gpfs01/home/mbzlld/data/stickleback/assemblies/hicovinds_fqs/Uist22617_R1.fastq.gz"
[[ "$INDIVIDUAL" == "duin" ]] && READS_REV="/gpfs01/home/mbzlld/data/stickleback/assemblies/hicovinds_fqs/Uist22617_R2.fastq.gz"

ATTEMPT=2
ASSEMBLY=/gpfs01/home/mbzlld/data/stickleback/assemblies/flye/${INDIVIDUAL}_$ATTEMPT/assembly.fasta
OUTDIR=/gpfs01/home/mbzlld/data/stickleback/assemblies/short_read_mapping

mkdir -p $OUTDIR
cd $OUTDIR

# map reads to assembly
minimap2 \
    -ax sr \
    -t $SLURM_CPUS_PER_TASK \
    $ASSEMBLY $READS_FWD $READS_REV > $(basename ${READS_FWD%_*})_map_$(basename ${ASSEMBLY%.*})_${INDIVIDUAL}_${ATTEMPT}.sam 

# sort the sam file and convert to bam format
samtools sort \
    --threads $SLURM_CPUS_PER_TASK \
    --output-fmt BAM \
    -o $(basename ${READS_FWD%_*})_map_$(basename ${ASSEMBLY%.*})_${INDIVIDUAL}_${ATTEMPT}.bam $(basename ${READS_FWD%_*})_map_$(basename ${ASSEMBLY%.*})_${INDIVIDUAL}_${ATTEMPT}.sam

# index the bam
samtools index \
    --threads $SLURM_CPUS_PER_TASK \
    $(basename ${READS_FWD%_*})_map_$(basename ${ASSEMBLY%.*})_${INDIVIDUAL}_${ATTEMPT}.bam

# remove sam file
rm $(basename ${READS_FWD%_*})_map_$(basename ${ASSEMBLY%.*})_${INDIVIDUAL}_${ATTEMPT}.sam

