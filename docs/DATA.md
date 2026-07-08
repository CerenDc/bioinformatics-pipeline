# Data

## Sample

The default local file names use the sample identifier `SRR957824`.

For a fully reproducible public release, document the input read source before running the pipeline, including:

- source database, such as SRA, ENA, or NCBI;
- public accession or sample record URL;
- organism or strain, when available from the source record;
- sequencing strategy and layout;
- download date;
- command used to download or subsample the reads.

## Git Policy

Raw FASTQ files, processed FASTQ files, SAM/BAM/BAI alignment files, Bowtie2 indexes, and quality-control reports are not versioned. They should be regenerated with `scripts/run_pipeline.sh` or retrieved from their documented public source.

The reference FASTA in `data/reference/` is versioned because it is small and defines the mapping target used by the pipeline.
