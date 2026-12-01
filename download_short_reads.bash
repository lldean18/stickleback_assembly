#!/bin/bash
# Laura Dean
# 1/12/26

# script to pull data to Ada from sharepoint with rclone

#SBATCH --time=12:00:00
#SBATCH --job-name=rclone
#SBATCH --partition=defq
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=4
#SBATCH --mem=8g
#SBATCH --output=/gpfs01/home/mbzlld/code_and_scripts/slurm_out_scripts/slurm-%x-%j.out

# setup env
module load rclone-uon/1.65.2

#MacCollLab1:Laura_Dean/HPC_data_backup/Long_read_data/hicovinds_fqs /gpfs01/home/mbzlld/data/stickleback/assemblies/hicovinds_fqs
#MacCollLab1:Laura_Dean/HPC_data_backup/Long_read_data/hicovinds_fqs /gpfs01/home/mbzlld/data/stickleback/assemblies/hicovinds_fqs

# copy the files with rclone
rclone --transfers 4 --checkers 4 --bwlimit 200M --onedrive-chunk-size 50M --copy-links --checksum copy \
MacCollLab2:HPC_data_backup/bigdata/trimmed_fqs/Uist22617_R1.fastq.gz /gpfs01/home/mbzlld/data/stickleback/assemblies/hicovinds_fqs/ -v

rclone --transfers 4 --checkers 4 --bwlimit 200M --onedrive-chunk-size 50M --copy-links --checksum copy \
MacCollLab2:HPC_data_backup/bigdata/trimmed_fqs/Uist22617_R2.fastq.gz /gpfs01/home/mbzlld/data/stickleback/assemblies/hicovinds_fqs/ -v

rclone --transfers 4 --checkers 4 --bwlimit 200M --onedrive-chunk-size 50M --copy-links --checksum copy \
MacCollLab2:HPC_data_backup/bigdata/trimmed_fqs/Uist22703_R1.fastq.gz /gpfs01/home/mbzlld/data/stickleback/assemblies/hicovinds_fqs/ -v

rclone --transfers 4 --checkers 4 --bwlimit 200M --onedrive-chunk-size 50M --copy-links --checksum copy \
MacCollLab2:HPC_data_backup/bigdata/trimmed_fqs/Uist22703_R2.fastq.gz /gpfs01/home/mbzlld/data/stickleback/assemblies/hicovinds_fqs/ -v


# Check the directory has copied successfully
rclone check --one-way \
MacCollLab2:HPC_data_backup/bigdata/trimmed_fqs/Uist22617_R1.fastq.gz /gpfs01/home/mbzlld/data/stickleback/assemblies/hicovinds_fqs/Uist22617_R1.fastq.gz

rclone check --one-way \
MacCollLab2:HPC_data_backup/bigdata/trimmed_fqs/Uist22617_R2.fastq.gz /gpfs01/home/mbzlld/data/stickleback/assemblies/hicovinds_fqs/Uist22617_R2.fastq.gz

rclone check --one-way \
MacCollLab2:HPC_data_backup/bigdata/trimmed_fqs/Uist22703_R1.fastq.gz /gpfs01/home/mbzlld/data/stickleback/assemblies/hicovinds_fqs/Uist22703_R1.fastq.gz

rclone check --one-way \
MacCollLab2:HPC_data_backup/bigdata/trimmed_fqs/Uist22703_R2.fastq.gz /gpfs01/home/mbzlld/data/stickleback/assemblies/hicovinds_fqs/Uist22703_R2.fastq.gz

# unload module
module unload rclone-uon/1.65.2

