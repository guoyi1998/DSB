#!/bin/bash

hicFindTADs=/opt/hicexplorer-3.7.2/bin/hicFindTADs
hicConvertFormat=/opt/hicexplorer-3.7.2/bin/hicConvertFormat

cd /mnt/disk5/2/hhy/APH_DMSO_paper/Micro-C_data

for i in APH DMSO
do
	$hicConvertFormat -m ${i}.mcool::/resolutions/10000 --inputFormat cool --outputFormat h5 --resolutions 10000 --outFileName ${i}_10kb.h5

	${hicFindTADs} --matrix ${i}_10kb.h5 \
		--minDepth 50000 \
		--maxDepth 100000 \
		--step 10000 \
		--thresholdComparisons 0.05 \
		--delta 0.01 \
		--correctForMultipleTesting fdr \
		-p 40 \
		--outPrefix ${i}_TAD_10kb
done

