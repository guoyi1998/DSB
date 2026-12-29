#!/bin/bash
PYTHON=/mnt/disk1/1/gy/software/envs/hic-pro/bin/python3.9
PEAKACHU=/mnt/disk1/1/gy/.local/bin/peakachu
Model=/home/gy/software/Peakachu/high-confidence.650million.5kb.w6.pkl

#/mnt/disk1/1/gy/.local/bin/peakachu depth -p K562_MicroC_DMSO.mcool::/resolutions/5000
for i in APH DMSO
do
${PEAKACHU} score_genome -r 5000 \
	-p ${i}.mcool::/resolutions/5000 \
	--clr-weight-name weight \
	-m ${Model} \
	--chroms "#" X \
	-O ${i}_peakachu_loop_5kb.bedpe


${PEAKACHU} pool -r 5000 -i ${i}_peakachu_loop_5kb.bedpe -o ${i}_peakachu_loop_5kb_0.9.bedpe -t 0.9
done

