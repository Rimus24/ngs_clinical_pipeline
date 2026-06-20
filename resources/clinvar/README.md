# ClinVar database

This directory contains the ClinVar database used for clinical interpretation of genetic variants.

## Description

ClinVar is a public database of clinically relevant genetic variants.

It is used for:

- Pathogenicity assessment
- Clinical significance annotation
- Disease association mapping

## Required files
clinvar.vcf.gz
clinvar.vcf.gz.tbi


## Download

From NCBI FTP:

```bash
wget https://ftp.ncbi.nlm.nih.gov/pub/clinvar/vcf_GRCh38/clinvar.vcf.gz
wget https://ftp.ncbi.nlm.nih.gov/pub/clinvar/vcf_GRCh38/clinvar.vcf.gz.tbi

## Indexing
tabix -p vcf clinvar.vcf.gz

## Usage in pipeline
-v ${projectDir}/resources/clinvar:/data/clinvar
