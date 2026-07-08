# Project Structure

This repository separates versioned project assets from files that should be regenerated locally.

## Versioned

- `README.md`: project overview, installation, usage, and reproducibility notes.
- `environment.yml`: pinned Conda environment for the pipeline tools.
- `scripts/`: executable pipeline scripts.
- `config/`: lightweight configuration files, including adapter sequences.
- `data/reference/`: small reference FASTA used by the mapping workflow.
- `docs/`: supporting documentation.
- `.github/workflows/`: continuous-integration checks.

## Not Versioned

- `data/raw/`: local raw FASTQ files.
- `data/processed/`: trimmed FASTQ outputs.
- `results/`: FastQC reports, MultiQC reports, Bowtie2 indexes, and alignment files.
- `tools/`: locally downloaded external tools or archives, when needed outside Conda.

This layout keeps the repository lightweight while preserving the code, configuration, and documentation required to reproduce the pipeline.
