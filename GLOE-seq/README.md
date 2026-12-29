# END-seq/GLOE-seq Snakemake workflow

## Dry-run: inspect the workflow DAG without executing any steps
```bash
snakemake --profile profiles/default --dry-run
```
## Execute the workflow
```bash
snakemake --profile profiles/default
```

## Outputs
- `results/trimmed/: trimmed FASTQ files, Trim Galore trimming reports, and FastQC results`
- `results/alignment/: coordinate-sorted BAM files (unsorted _q10.bam files are removed automatically via temp())`
- `results/dedup/: final deduplicated _dedu.bam, _dedu.bai index, and Picard .metrics.txt files`
- `results/qc/bowtie2/: Bowtie2 alignment statistics (equivalent to the original ${i}.stat files)`
- `results/logs/ and results/benchmarks/: per-rule log files and runtime benchmarks`