Clinical WES Variant Calling and Interpretation Pipeline

Overview
This repository contains a reproducible bioinformatics pipeline for Whole Exome Sequencing (WES) analysis, implemented using Nextflow DSL2 and containerized with Docker.

The workflow processes raw FASTQ files through alignment, variant calling, functional annotation, and clinical interpretation, generating structured clinical reports in JSON and HTML formats.

The pipeline integrates:

Quality control (FastQC, MultiQC)
Read alignment (Minimap2, GRCh38)
Variant calling (GATK HaplotypeCaller)
Functional annotation (Ensembl VEP v115)
Clinical annotation (ClinVar)
ACMG-inspired rule-based classification
Automated clinical report generation

Data type
Technology: Whole Exome Sequencing (WES)
Input: FASTQ (paired-end or single-end)
Reference genome: GRCh38/hg38
Output: Annotated VCF + clinical reports

Workflow architecture
The pipeline follows a modular dataflow architecture, where each step is an independent Nextflow process connected through asynchronous channels.

Pipeline stages:
Quality control
FastQC
MultiQC
Alignment
Minimap2 (GRCh38 reference)
BAM processing
Sorting, indexing, read group assignment (SAMtools, Picard)
Variant calling
GATK HaplotypeCaller
Functional annotation
Ensembl VEP v115
ClinVar integration (tabix-indexed VCF)
Clinical interpretation
Rule-based ACMG-like classification
Integration of VEP consequence + ClinVar evidence
Reporting
JSON structured report
HTML clinical report

Repository structure
ngs_clinical_pipeline/
├── main.nf
├── nextflow.config
├── modules/
│   ├── fastqc.nf
│   ├── minimap2.nf
│   ├── sam_to_bam.nf
│   ├── add_readgroups.nf
│   ├── sort_bam.nf
│   ├── index_bam.nf
│   ├── haplotypecaller.nf
│   ├── vep.nf
│   ├── parse_vep.nf
│   ├── acmg.nf
│   ├── clinical_report.nf
├── resources/
│   ├── vep_cache/
│   └── clinvar/
│       ├── clinvar.vcf.gz
│       ├── clinvar.vcf.gz.tbi
├── data/
│   └── fastq/
├── reference/
│   └── GRCh38.fa
├── results/
└── README.md

Requirements
Software
Nextflow ≥ 22.10
Docker ≥ 20.10
Java ≥ 11

Hardware (recommended)
≥ 4 CPU cores
≥ 16 GB RAM (32 GB recommended for WES)
≥ 100 GB storage

Installation
git clone https://github.com/<user>/<repo>.git
cd ngs_clinical_pipeline

ClinVar database
ClinVar must be provided as a bgzipped and tabix-indexed VCF file.
Required location:
resources/clinvar/clinvar.vcf.gz
resources/clinvar/clinvar.vcf.gz.tbi
Index generation:
tabix -p vcf clinvar.vcf.gz

Execution
Run the full pipeline with Docker:
nextflow run main.nf -resume

Outputs
Variant annotation (VEP)
.vep.vcf
Clinical interpretation (ACMG-like)
.acmg.json

Final clinical report
.clinical_report.json
.clinical_report.html

Clinical interpretation model
The pipeline implements a rule-based ACMG-inspired classification system, integrating:

Functional consequence (VEP)
ClinVar clinical significance
Heuristic rules derived from ACMG/AMP guidelines
Output categories:
Pathogenic-like
Likely pathogenic-like
Variant of Uncertain Significance (VUS)
Likely benign

Reproducibility
This workflow is fully reproducible thanks to:
Docker containerization
Nextflow DSL2 dataflow execution
Version-locked bioinformatics tools
Deterministic processing steps

Nextflow features used:
Parallel execution
Caching system
Resume capability (-resume)

Software versions
Tool	Version
FastQC	v0.11.9
MultiQC	v1.12
Minimap2	v2.26
SAMtools	v1.17
Picard	v3.1.1
GATK	v4.5.0.0
Ensembl VEP	v115
ClinVar	June 2026 release (GRCh38)

Technical notes
Designed for human WES (GRCh38)
ClinVar must be indexed with tabix
VEP cache must be mounted inside container
ACMG classification is rule-based (non-machine learning)
Optimized for reproducibility rather than clinical certification

Citation
If you use this pipeline, please cite the following works:

- Di Tommaso, P. et al. (2017). *Nextflow enables reproducible computational workflows*. Nature Biotechnology. https://doi.org/10.1038/nbt.3820  
- McLaren, W. et al. (2016). *The Ensembl Variant Effect Predictor*. Genome Biology. https://doi.org/10.1186/s13059-016-0974-4  
- McKenna, A. et al. (2010). *The Genome Analysis Toolkit*. Genome Research. https://doi.org/10.1101/gr.107524.110  
- Andrews, S. (2010). *FastQC: A quality control tool for high throughput sequence data*.  
- Ewels, P. et al. (2016). *MultiQC: summarize analysis results for multiple tools and samples in a single report*. Bioinformatics. https://doi.org/10.1093/bioinformatics/btw354

Author
Pipeline developed for academic research in clinical genomics and WES variant interpretation.
