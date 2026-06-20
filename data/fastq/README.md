# Data (WES input data)

This directory contains the input sequencing data required for running the NGS clinical pipeline.

## Description

The pipeline is designed for **Whole-Exome Sequencing (WES)** data analysis. It processes raw sequencing reads in FASTQ format to perform:

- Quality control (FastQC / MultiQC)
- Alignment to the reference genome (GRCh38)
- Variant calling (GATK HaplotypeCaller)
- Functional annotation (VEP)
- Clinical interpretation (ACMG/AMP classification)

## Input format

The pipeline expects FASTQ files:
*.fastq
*.fastq.gz


## Recommended structure
data/
└── fastq/
├── sample_1.fastq.gz
└── sample_2.fastq.gz


## Data source

Public datasets from NCBI Sequence Read Archive (SRA) can be used.

Example:
- SRR19077771 (WES human breast cancer sample)

## Note

This pipeline is generic for WES analysis and not restricted to a specific disease.
