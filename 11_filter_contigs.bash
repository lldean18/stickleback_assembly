#!/bin/bash
# Laura Dean
# 8/12/26

# code used to filter assemblies

# setup env
source $HOME/.bash_profile

INDIVIDUAL=scad
ATTEMPT=2

OUTDIR=/gpfs01/home/mbzlld/data/stickleback/assemblies/flye/${INDIVIDUAL}_${ATTEMPT}
mkdir -p $OUTDIR
cd $OUTDIR


conda activate seqtk
seqtk subseq assembly.fasta ${INDIVIDUAL}_${ATTEMPT}_retained_contigs.txt > ${INDIVIDUAL}_${ATTEMPT}.fasta
conda deactivate

