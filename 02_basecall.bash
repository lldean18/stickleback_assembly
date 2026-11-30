#!/bin/bash
# Laura Dean
# 26/11/26

# script to basecall raw pod5 files

#SBATCH --job-name=basecall_stickleback
#SBATCH --partition=ampereq
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=40
#SBATCH --gres=gpu:A100-full:1
#SBATCH --mem=256g
#SBATCH --time=167:00:00
#SBATCH --output=/gpfs01/home/mbzlld/code_and_scripts/slurm_out_scripts/slurm-%x-%j.out
#SBATCH --array=1-2

# --partition=ampere-devq
# --qos=gpu-dev
# --cpus-per-task=12

# setup env
module load cuda-12.2.2

#INDIVIDUAL=$(sed -n "${SLURM_ARRAY_TASK_ID}p" ~/code_and_scripts/config_files/stickleback_basecalling_array_config.txt)
INDIVIDUAL=scad

[[ "$INDIVIDUAL" == "scad" ]] && BARCODE="barcode75"
[[ "$INDIVIDUAL" == "duin" ]] && BARCODE="barcode87"

OUTDIR=~/data/stickleback/assemblies/basecalls
mkdir -p $OUTDIR


# print info
echo "SUP basecalling for $INDIVIDUAL with the barcode $BARCODE..."

PATH=~/software_bin/dorado-0.9.6-linux-x64/bin:$PATH

# basecall the simplex reads
~/software_bin/dorado-0.9.6-linux-x64/bin/dorado basecaller \
--recursive \
--models-directory /gpfs01/home/mbzlld/data/dorado_models/dorado_models \
--verbose \
sup@latest \
~/data/stickleback/assemblies/pod5s/$INDIVIDUAL > $OUTDIR/${INDIVIDUAL}_SUP.bam


# print info
echo "Finished running Dorado for $INDIVIDUAL"

# cleanup env
module unload cuda-12.2.2


