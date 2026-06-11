#!/bin/bash
#SBATCH -J Species
#SBATCH -o Species
#SBATCH -e Species
#SBATCH -p shared
#SBATCH -n 1
#SBATCH --time=3-00:00:00
#SBATCH --mem=100000
#SBATCH --mail-type=ALL

module load Miniforge3
source activate snparcher
snakemake \
  --executor slurm \
  --snakefile snpArcher/workflow/Snakefile \
  --directory SPECIES \
  --workflow-profile SPECIES/workflow-profiles/default \
  --use-conda \
  --jobs 100 \
  --retries 3 \
  --latency-wait 20
conda deactivate
