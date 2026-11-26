#!/bin/bash
# Laura Dean
# 26/11/26

# script to convert fast5 files to pod5 format

# setup env
conda activate tmux
tmux new -t pod5
srun --partition defq --cpus-per-task 2 --mem 10g --time 24:00:00 --pty bash
source $HOME/.bash_profile
conda activate pod5


##  # List of fast5 files for Scad
##  /share/MacColl_shared/Long_read_data/ds1069_4_M1/20220405_1113_X3_FAQ30838_243e8cf7/fast5_pass/barcode75/*.fast5
##  /share/MacColl_shared/Long_read_data/ds1069_4_M1/20220404_0905_X3_FAQ30838_5b9dac14/fast5_pass/barcode75/*.fast5
##  /share/MacColl_shared/Long_read_data/ds1069_4_P1/20220511_1613_2F_PAM53765_ca058acc/fast5_pass/barcode75/*.fast5
##  /share/MacColl_shared/Long_read_data/ds1069_4_P1/20220510_1247_2F_PAM53765_c2c01f2e/fast5_pass/barcode75/*.fast5
##  /share/MacColl_shared/Long_read_data/ds1069_4_P1A/20220512_1429_2B_PAK06166_0e94c5d0/fast5_pass/barcode75/*.fast5
##  /share/MacColl_shared/Long_read_data/ds1069_4_P1A/20220516_1452_2B_PAK06166_f15fa161/fast5_pass/barcode75/*.fast5
##  
##  /share/MacColl_shared/Long_read_data/ds1069_4_M1/20220405_1113_X3_FAQ30838_243e8cf7/fast5_fail/barcode75/*.fast5
##  /share/MacColl_shared/Long_read_data/ds1069_4_M1/20220404_0905_X3_FAQ30838_5b9dac14/fast5_fail/barcode75/*.fast5
##  /share/MacColl_shared/Long_read_data/ds1069_4_P1/20220511_1613_2F_PAM53765_ca058acc/fast5_fail/barcode75/*.fast5
##  /share/MacColl_shared/Long_read_data/ds1069_4_P1/20220510_1247_2F_PAM53765_c2c01f2e/fast5_fail/barcode75/*.fast5
##  /share/MacColl_shared/Long_read_data/ds1069_4_P1A/20220512_1429_2B_PAK06166_0e94c5d0/fast5_fail/barcode75/*.fast5
##  /share/MacColl_shared/Long_read_data/ds1069_4_P1A/20220516_1452_2B_PAK06166_f15fa161/fast5_fail/barcode75/*.fast5
##  
##  # List of fast5 files for Duin
##  /share/MacColl_shared/Long_read_data/ds1069_4_M1/20220405_1113_X3_FAQ30838_243e8cf7/fast5_pass/barcode87/*.fast5
##  /share/MacColl_shared/Long_read_data/ds1069_4_M1/20220404_0905_X3_FAQ30838_5b9dac14/fast5_pass/barcode87/*.fast5
##  /share/MacColl_shared/Long_read_data/ds1069_4_P1/20220511_1613_2F_PAM53765_ca058acc/fast5_pass/barcode87/*.fast5
##  /share/MacColl_shared/Long_read_data/ds1069_4_P1/20220510_1247_2F_PAM53765_c2c01f2e/fast5_pass/barcode87/*.fast5
##  /share/MacColl_shared/Long_read_data/ds1069_4_P1A/20220512_1429_2B_PAK06166_0e94c5d0/fast5_pass/barcode87/*.fast5
##  /share/MacColl_shared/Long_read_data/ds1069_4_P1A/20220516_1452_2B_PAK06166_f15fa161/fast5_pass/barcode87/*.fast5
##  
##  /share/MacColl_shared/Long_read_data/ds1069_4_M1/20220405_1113_X3_FAQ30838_243e8cf7/fast5_fail/barcode87/*.fast5
##  /share/MacColl_shared/Long_read_data/ds1069_4_M1/20220404_0905_X3_FAQ30838_5b9dac14/fast5_fail/barcode87/*.fast5
##  /share/MacColl_shared/Long_read_data/ds1069_4_P1/20220511_1613_2F_PAM53765_ca058acc/fast5_fail/barcode87/*.fast5
##  /share/MacColl_shared/Long_read_data/ds1069_4_P1/20220510_1247_2F_PAM53765_c2c01f2e/fast5_fail/barcode87/*.fast5
##  /share/MacColl_shared/Long_read_data/ds1069_4_P1A/20220512_1429_2B_PAK06166_0e94c5d0/fast5_fail/barcode87/*.fast5
##  /share/MacColl_shared/Long_read_data/ds1069_4_P1A/20220516_1452_2B_PAK06166_f15fa161/fast5_fail/barcode87/*.fast5


# FOR SCAD PASS READS
for file in /share/MacColl_shared/Long_read_data/ds1069_4_M1/20220405_1113_X3_FAQ30838_243e8cf7/fast5_pass/barcode75/*.fast5 \
/share/MacColl_shared/Long_read_data/ds1069_4_M1/20220404_0905_X3_FAQ30838_5b9dac14/fast5_pass/barcode75/*.fast5 \
/share/MacColl_shared/Long_read_data/ds1069_4_P1/20220511_1613_2F_PAM53765_ca058acc/fast5_pass/barcode75/*.fast5 \
/share/MacColl_shared/Long_read_data/ds1069_4_P1/20220510_1247_2F_PAM53765_c2c01f2e/fast5_pass/barcode75/*.fast5 \
/share/MacColl_shared/Long_read_data/ds1069_4_P1A/20220512_1429_2B_PAK06166_0e94c5d0/fast5_pass/barcode75/*.fast5 \
/share/MacColl_shared/Long_read_data/ds1069_4_P1A/20220516_1452_2B_PAK06166_f15fa161/fast5_pass/barcode75/*.fast5
do
pod5 convert \
fast5 $file \
--output /gpfs01/home/mbzlld/data/stickleback/assemblies/pod5s/scad/pass/$(basename ${file%.*}).pod5
done

# FOR SCAD FAIL READS
for file in /share/MacColl_shared/Long_read_data/ds1069_4_M1/20220405_1113_X3_FAQ30838_243e8cf7/fast5_fail/barcode75/*.fast5 \
/share/MacColl_shared/Long_read_data/ds1069_4_M1/20220404_0905_X3_FAQ30838_5b9dac14/fast5_fail/barcode75/*.fast5 \
/share/MacColl_shared/Long_read_data/ds1069_4_P1/20220511_1613_2F_PAM53765_ca058acc/fast5_fail/barcode75/*.fast5 \
/share/MacColl_shared/Long_read_data/ds1069_4_P1/20220510_1247_2F_PAM53765_c2c01f2e/fast5_fail/barcode75/*.fast5 \
/share/MacColl_shared/Long_read_data/ds1069_4_P1A/20220512_1429_2B_PAK06166_0e94c5d0/fast5_fail/barcode75/*.fast5 \
/share/MacColl_shared/Long_read_data/ds1069_4_P1A/20220516_1452_2B_PAK06166_f15fa161/fast5_fail/barcode75/*.fast5
do
pod5 convert \
fast5 $file \
--output /gpfs01/home/mbzlld/data/stickleback/assemblies/pod5s/scad/fail/$(basename ${file%.*}).pod5
done

# FOR DUIN PASS READS
for file in /share/MacColl_shared/Long_read_data/ds1069_4_M1/20220405_1113_X3_FAQ30838_243e8cf7/fast5_pass/barcode87/*.fast5 \
/share/MacColl_shared/Long_read_data/ds1069_4_M1/20220404_0905_X3_FAQ30838_5b9dac14/fast5_pass/barcode87/*.fast5 \
/share/MacColl_shared/Long_read_data/ds1069_4_P1/20220511_1613_2F_PAM53765_ca058acc/fast5_pass/barcode87/*.fast5 \
/share/MacColl_shared/Long_read_data/ds1069_4_P1/20220510_1247_2F_PAM53765_c2c01f2e/fast5_pass/barcode87/*.fast5 \
/share/MacColl_shared/Long_read_data/ds1069_4_P1A/20220512_1429_2B_PAK06166_0e94c5d0/fast5_pass/barcode87/*.fast5 \
/share/MacColl_shared/Long_read_data/ds1069_4_P1A/20220516_1452_2B_PAK06166_f15fa161/fast5_pass/barcode87/*.fast5
do
pod5 convert \
fast5 $file \
--output /gpfs01/home/mbzlld/data/stickleback/assemblies/pod5s/duin/pass/$(basename ${file%.*}).pod5
done

# FOR DUIN FAIL READS
for file in /share/MacColl_shared/Long_read_data/ds1069_4_M1/20220405_1113_X3_FAQ30838_243e8cf7/fast5_fail/barcode87/*.fast5 \
/share/MacColl_shared/Long_read_data/ds1069_4_M1/20220404_0905_X3_FAQ30838_5b9dac14/fast5_fail/barcode87/*.fast5 \
/share/MacColl_shared/Long_read_data/ds1069_4_P1/20220511_1613_2F_PAM53765_ca058acc/fast5_fail/barcode87/*.fast5 \
/share/MacColl_shared/Long_read_data/ds1069_4_P1/20220510_1247_2F_PAM53765_c2c01f2e/fast5_fail/barcode87/*.fast5 \
/share/MacColl_shared/Long_read_data/ds1069_4_P1A/20220512_1429_2B_PAK06166_0e94c5d0/fast5_fail/barcode87/*.fast5 \
/share/MacColl_shared/Long_read_data/ds1069_4_P1A/20220516_1452_2B_PAK06166_f15fa161/fast5_fail/barcode87/*.fast5
do
pod5 convert \
fast5 $file \
--output /gpfs01/home/mbzlld/data/stickleback/assemblies/pod5s/duin/fail/$(basename ${file%.*}).pod5
done

