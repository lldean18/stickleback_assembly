#!/usr/bin/env bash
set -euo pipefail

source $HOME/.bash_profile
conda activate seqkit

input=${1:?Usage: split_fasta.sh genome.fasta}
filename=$(basename -- "$input")

# Remove a common FASTA extension, optionally followed by .gz.
base=${filename%.gz}
base=${base%.fasta}
base=${base%.fna}
base=${base%.fa}
base=${base%.fas}

outdir="$(dirname -- "$input")/${base}_split"
mkdir -p "$outdir"

seqkit split \
  --by-id \
  --out-dir "$outdir" \
  --id-regexp '^>(\S+)' \
  "$input"

##  # Rename seqkit's output files to include the original base name.
##  for file in "$outdir"/*; do
##    [[ -f "$file" ]] || continue
##    contig=${file##*/}
##    contig=${contig%.*}
##    mv -- "$file" "$outdir/${base}_${contig}.fasta"
##  done

conda deactivate

