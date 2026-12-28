#!/bin/bash
trim_galore=/usr/local/bin/trim_galore
cutadapt=/usr/local/bin/cutadapt
bowtie2=/opt/bowtie2-2.4.5/bowtie2
JAVA=/usr/bin/java
PICARD=/mnt/disk1/1/gy/software/Picard/picard.jar
samtools=/usr/local/bin/samtools

mkdir trimAdapt
for i in 231029PA 231029PD
do
	$trim_galore -q 20 -j 10 --phred33 --stringency 3 --length 20 -e 0.1 --fastqc --gzip -o trimAdapt/ --path_to_cutadapt $cutadapt ${i}_R1.fq.gz
	$bowtie2 -t -q -p 60 --very-sensitive -X 2000 --score-min L,0,-0.4 -x /ssd/index/bowtie2/hg38XX -U trimAdapt/${i}_R1_trimmed.fq.gz 2> ${i}.stat | $samtools view -@ 60 -bh -q 10 -o ${i}_q10.bam -
	$samtools sort -@ 40 -o ${i}_q10.sort.bam ${i}_q10.bam
	rm ${i}_q10.bam
	$JAVA -Xmx40g -jar $PICARD MarkDuplicates \
		I=${i}_q10.sort.bam \
		O=${i}_dedu.bam \
		M=${i}.m \
		REMOVE_DUPLICATES=true \
	 	CREATE_INDEX=true

done
