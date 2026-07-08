#!/usr/bin/env bash
set -euo pipefail

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

SAMPLE_ID="${SAMPLE_ID:-SRR957824}"
READ1="${READ1:-${PROJECT_ROOT}/data/raw/${SAMPLE_ID}_500K_R1.fastq.gz}"
READ2="${READ2:-${PROJECT_ROOT}/data/raw/${SAMPLE_ID}_500K_R2.fastq.gz}"
REFERENCE="${REFERENCE:-${PROJECT_ROOT}/data/reference/pO157_Sakai.fasta}"
ADAPTERS="${ADAPTERS:-${PROJECT_ROOT}/config/adaptors.txt}"
THREADS="${THREADS:-4}"

PROCESSED_DIR="${PROJECT_ROOT}/data/processed"
FASTQC_DIR="${PROJECT_ROOT}/results/qc/fastqc"
MULTIQC_DIR="${PROJECT_ROOT}/results/qc/multiqc"
ALIGNMENT_DIR="${PROJECT_ROOT}/results/alignment"

mkdir -p "${PROCESSED_DIR}" "${FASTQC_DIR}" "${MULTIQC_DIR}" "${ALIGNMENT_DIR}"

CLEAN_R1="${PROCESSED_DIR}/${SAMPLE_ID}_clean_R1.fastq.gz"
CLEAN_R2="${PROCESSED_DIR}/${SAMPLE_ID}_clean_R2.fastq.gz"
UNPAIRED_R1="${PROCESSED_DIR}/${SAMPLE_ID}_unpaired_R1.fastq.gz"
UNPAIRED_R2="${PROCESSED_DIR}/${SAMPLE_ID}_unpaired_R2.fastq.gz"
INDEX_PREFIX="${ALIGNMENT_DIR}/pO157_Sakai"
SAM_OUT="${ALIGNMENT_DIR}/${SAMPLE_ID}.sam"
BAM_OUT="${ALIGNMENT_DIR}/${SAMPLE_ID}.bam"
SORTED_BAM="${ALIGNMENT_DIR}/${SAMPLE_ID}.sorted.bam"

echo "[1/6] FastQC on raw reads"
fastqc -t "${THREADS}" -o "${FASTQC_DIR}" "${READ1}" "${READ2}"

echo "[2/6] Trimming reads with Trimmomatic"
trimmomatic PE \
  -threads "${THREADS}" \
  "${READ1}" "${READ2}" \
  "${CLEAN_R1}" "${UNPAIRED_R1}" \
  "${CLEAN_R2}" "${UNPAIRED_R2}" \
  "ILLUMINACLIP:${ADAPTERS}:2:30:10" \
  SLIDINGWINDOW:4:20 \
  MINLEN:36

echo "[3/6] FastQC on cleaned reads"
fastqc -t "${THREADS}" -o "${FASTQC_DIR}" "${CLEAN_R1}" "${CLEAN_R2}"

echo "[4/6] Building Bowtie2 index"
bowtie2-build "${REFERENCE}" "${INDEX_PREFIX}"

echo "[5/6] Aligning cleaned reads"
bowtie2 -p "${THREADS}" -x "${INDEX_PREFIX}" -1 "${CLEAN_R1}" -2 "${CLEAN_R2}" -S "${SAM_OUT}"
samtools view -@ "${THREADS}" -bS "${SAM_OUT}" > "${BAM_OUT}"
samtools sort -@ "${THREADS}" -o "${SORTED_BAM}" "${BAM_OUT}"
samtools index "${SORTED_BAM}"

echo "[6/6] MultiQC report"
multiqc "${PROJECT_ROOT}" -o "${MULTIQC_DIR}" --force

echo "Pipeline completed for sample ${SAMPLE_ID}"
