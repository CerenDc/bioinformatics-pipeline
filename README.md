# Illumina Read Mapping Pipeline for pO157 Sakai

This repository contains a reproducible bioinformatics pipeline for quality control, read trimming, and paired-end Illumina read alignment against the `pO157_Sakai` plasmid reference.

The project is organized for a professional GitHub portfolio: source code, configuration, documentation, and the small reference FASTA are versioned, while raw reads, intermediate files, reports, alignments, indexes, and downloaded tool binaries are regenerated locally and excluded from Git.

## Objectives

- Assess raw and cleaned read quality with FastQC.
- Trim paired-end reads with Trimmomatic.
- Build a Bowtie2 index for the `pO157_Sakai` reference.
- Align cleaned reads to the reference with Bowtie2.
- Convert, sort, and index alignments with Samtools.
- Summarize quality-control outputs with MultiQC.

## Installation

Install the required tools with Conda or Mamba:

```bash
conda env create -f environment.yml
conda activate mapping-pipeline
```

The environment installs FastQC, MultiQC, Trimmomatic, Bowtie2, and Samtools from Bioconda/Conda-Forge.

## Input Data

The pipeline expects paired-end FASTQ files in `data/raw/`. By default, it looks for:

- `data/raw/SRR957824_500K_R1.fastq.gz`
- `data/raw/SRR957824_500K_R2.fastq.gz`

Raw FASTQ files are not included in this repository because they can be large. See [docs/DATA.md](docs/DATA.md) for the data policy and reproducibility notes.

## Usage

Run the full pipeline from the repository root:

```bash
bash scripts/run_pipeline.sh
```

Default inputs and configuration:

- Sample ID: `SRR957824`
- Reads: `data/raw/SRR957824_500K_R1.fastq.gz` and `data/raw/SRR957824_500K_R2.fastq.gz`
- Reference: `data/reference/pO157_Sakai.fasta`
- Adapter file: `config/adaptors.txt`
- Threads: `4`

You can override these defaults with environment variables:

```bash
SAMPLE_ID=MY_SAMPLE \
READ1=data/raw/MY_SAMPLE_R1.fastq.gz \
READ2=data/raw/MY_SAMPLE_R2.fastq.gz \
THREADS=8 \
bash scripts/run_pipeline.sh
```

## Outputs

Generated files are written to ignored output directories:

- `data/processed/`: trimmed paired and unpaired FASTQ files
- `results/qc/fastqc/`: FastQC reports
- `results/qc/multiqc/`: MultiQC report and supporting data
- `results/alignment/`: Bowtie2 index, SAM/BAM files, sorted BAM, and BAI index

## Project Structure

```text
.
├── .github/workflows/      # CI checks for shell script syntax
├── config/                 # Lightweight pipeline configuration
├── data/
│   ├── raw/                # Local raw FASTQ files, ignored by Git
│   ├── processed/          # Trimmed FASTQ outputs, ignored by Git
│   └── reference/          # Versioned reference FASTA
├── docs/                   # Project documentation
├── results/                # Generated outputs, ignored by Git
├── scripts/                # Reproducible pipeline scripts
└── environment.yml         # Conda environment definition
```

See [docs/PROJECT_STRUCTURE.md](docs/PROJECT_STRUCTURE.md) for more detail.

## Reproducibility Notes

- Tool versions are pinned in `environment.yml`.
- Raw reads and generated outputs are intentionally excluded from Git.
- The small reference FASTA is versioned to keep the mapping target explicit.
- To reproduce a run, record the public accession or download command for the FASTQ files in `docs/DATA.md`.
- The pipeline uses paths derived from the repository root, so it can be run from any working directory.
