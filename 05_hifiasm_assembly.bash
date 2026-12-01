#!/bin/bash
# Laura Dean
# 30/11/26

# script to assemble a genome with hifiasm v 0.25.0

#SBATCH --partition=hmemq
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=96
#SBATCH --mem=1000g
#SBATCH --time=140:00:00
#SBATCH --job-name=stickleback_assembly
#SBATCH --output=/gpfs01/home/mbzlld/code_and_scripts/slurm_out_scripts/slurm-%x-%j.out
#SBATCH --array=1-2

# setup env
source $HOME/.bash_profile
#conda create --name hifiasm_0.25.0 hifiasm -y
conda activate hifiasm_0.25.0

INDIVIDUAL=$(sed -n "${SLURM_ARRAY_TASK_ID}p" ~/code_and_scripts/config_files/stickleback_basecalling_array_config.txt)

ATTEMPT=1
READS=~/data/stickleback/assemblies/basecalls/${INDIVIDUAL}_SUP.fastq.gz
OUTDIR=~/data/stickleback/assemblies/hifiasm/${INDIVIDUAL}_$ATTEMPT

mkdir -p $OUTDIR
cd $OUTDIR

# print a line to the slurm output that says exactly what was done on this run
echo "This is hifiasm version 0.25.0 running on the file $READS and saving the output to the directory $OUTDIR"

# run hifiasm on the simplex reads with the new --ont flag to generate the assembly
hifiasm \
-t 96 \
--ont \
--dual-scaf \
--telo-m AACCCT \
-o $INDIVIDUAL \
$READS

# convert the final assembly to fasta format
awk '/^S/{print ">"$2;print $3}' $INDIVIDUAL.bp.p_ctg.gfa > $INDIVIDUAL.bp.p_ctg.fasta
awk '/^S/{print ">"$2;print $3}' $INDIVIDUAL.bp.hap1.p_ctg.gfa > $INDIVIDUAL.bp.hap1.p_ctg.fasta
awk '/^S/{print ">"$2;print $3}' $INDIVIDUAL.bp.hap2.p_ctg.gfa > $INDIVIDUAL.bp.hap2.p_ctg.fasta

# cleanup env
conda deactivate

