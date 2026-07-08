# Pipeline de mapping de reads Illumina sur pO157 Sakai

Ce dépôt contient une organisation reproductible pour un pipeline de contrôle qualité, nettoyage et alignement de reads Illumina paired-end sur la référence plasmidique `pO157_Sakai`.

Le projet a été structuré pour être publié sur GitHub : le code, la configuration et la documentation sont versionnés, tandis que les fichiers volumineux générés localement (`FASTQ`, `SAM`, `BAM`, index Bowtie2, rapports de sortie) sont exclus du suivi Git.

## Objectifs

- Contrôler la qualité des reads avec FastQC.
- Nettoyer les reads avec Trimmomatic.
- Construire l'index Bowtie2 de la référence.
- Aligner les reads nettoyés sur `pO157_Sakai`.
- Convertir, trier et indexer les alignements avec Samtools.
- Générer un rapport global avec MultiQC.

## Architecture du projet

```text
.
├── config/                 # Adaptateurs et paramètres de configuration
├── data/
│   ├── raw/                # FASTQ bruts, non versionnés
│   ├── processed/          # FASTQ nettoyés, non versionnés
│   └── reference/          # Génome/référence versionnable si de petite taille
├── docs/                   # Documentation du projet
├── results/                # Résultats générés, non versionnés
│   ├── alignment/
│   └── qc/
├── scripts/                # Scripts reproductibles
├── tools/                  # Outils externes locaux, non versionnés
└── environment.yml         # Environnement Conda
```

## Installation

Avec Conda ou Mamba :

```bash
conda env create -f environment.yml
conda activate mapping-pipeline
```

## Utilisation

Placez les reads paired-end dans `data/raw/`, puis lancez :

```bash
bash scripts/run_pipeline.sh
```

Le script utilise par défaut :

- `data/raw/SRR957824_500K_R1.fastq.gz`
- `data/raw/SRR957824_500K_R2.fastq.gz`
- `data/reference/pO157_Sakai.fasta`
- `config/adaptors.txt`

Les sorties sont générées dans :

- `data/processed/` pour les reads nettoyés
- `results/alignment/` pour les alignements
- `results/qc/` pour les rapports FastQC et MultiQC

## Publier sur GitHub

Après avoir créé un dépôt vide sur GitHub, associez-le à ce projet local :

```bash
git remote add origin git@github.com:VOTRE-UTILISATEUR/NOM-DU-REPO.git
git push -u origin main
```

## Remarque sur les données

Les fichiers de données brutes et les résultats d'alignement peuvent être volumineux. Ils ne sont donc pas suivis par Git. Pour rendre l'analyse entièrement reproductible, indiquez dans la documentation l'origine des données, par exemple l'identifiant SRA, ENA ou NCBI utilisé.
