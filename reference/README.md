# Reference genome (GRCh38)

This directory contains the reference genome used for alignment and variant calling.

## Genome version

- Genome Reference Consortium Human Build 38 (GRCh38)

## Required files
GRCh38.fa
GRCh38.fa.fai
GRCh38.dict


## Download
Download from Ensembl:

```bash
wget ftp://ftp.ensembl.org/pub/release-115/fasta/homo_sapiens/dna/
Homo_sapiens.GRCh38.dna.primary_assembly.fa.gz

## Uncompress:

gunzip Homo_sapiens.GRCh38.dna.primary_assembly.fa.gz

## Indexing
samtools faidx GRCh38.fa
gatk CreateSequenceDictionary -R GRCh38.fa

## Pipeline usage
### Set in Nextflow configuration:

params.ref = "reference/GRCh38.fa"
