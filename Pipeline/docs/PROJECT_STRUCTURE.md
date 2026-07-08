# Structure du dépôt

Ce dépôt sépare clairement les éléments à publier et les éléments à régénérer localement.

## Versionné par Git

- `README.md` : présentation du projet et instructions.
- `environment.yml` : environnement logiciel reproductible.
- `scripts/` : scripts du pipeline.
- `config/` : fichiers de configuration légers.
- `data/reference/` : petite référence FASTA utile à la reproductibilité.
- `docs/` : documentation et références.

## Non versionné par Git

- `data/raw/` : reads bruts FASTQ.
- `data/processed/` : reads filtrés/nettoyés.
- `results/` : rapports QC, alignements, index et fichiers générés.
- `tools/` : outils téléchargés localement.

Cette séparation évite de publier des fichiers lourds tout en gardant le pipeline compréhensible et réutilisable.
