#!/bin/bash
computeMatrix=/opt/deepTools-3.3.1/bin/computeMatrix

$computeMatrix reference-point -S DMSO_R1.bw APH_R1.bw APH_DMSO_log2.bw \
	-R /mnt/disk4/public/RefBed/refGene_hg38/hg38_refGene_noOL.bed \
	--beforeRegionStartLength 5000 \
	--afterRegionStartLength 5000 \
	--referencePoint "TSS" \
	--binSize 50 \
	--missingDataAsZero \
	--numberOfProcessors 40 \
	--outFileName All_gene_H2AX_TSS.gz \
	--samplesLabel DMSO APH "Log2(APH/DMSO)" \
	--outFileSortedRegions 1.bed


/opt/deepTools-3.3.1/bin/plotHeatmap --matrixFile All_gene_H2AX_TSS.gz \
	--outFileName All_gene_H2AX_TSS_change_color.pdf \
	--startLabel "start" --endLabel "end" \
	--dpi 400 --samplesLabel DMSO APH "Log2(APH/DMSO)" \
	--colorList "white,#ECE9F2,#CCC5DE,#9D90BA,#705B92,#493361" "white,#ECE9F2,#CCC5DE,#9D90BA,#705B92,#493361" "#08468C,white,#c2212b" \
	--zMin 0 0 -0.6 --zMax 1 1 0.6 --whatToShow "heatmap and colorbar" \
	--heatmapWidth 3 --heatmapHeight 6


/opt/deepTools-3.3.1/bin/plotProfile --plotType lines \
	--matrixFile file.gz \
	--outFileName file.pdf \
	--refPointLabel "Motif" \
	--dpi 400 \
	--samplesLabel DMSO APH \
	--plotHeight 6 \
	--plotWidth 6 \
	--regionsLabel "Top"



