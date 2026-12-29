#!/bin/bash

OUTPUTDIR=/mnt/disk5/2/hhy/loMNase-seq/merge_all_data/peak
MACS2=/opt/MACS-2.2.5/bin/macs2

for i in APH DMSO
do
	$MACS2 callpeak -t ${i}_all.bam \
		--name ${i} \
		-B \
		-q 0.05 \
		-f BAMPE \
		-g hs \
		--keep-dup all \
		--outdir $OUTPUTDIR
done

