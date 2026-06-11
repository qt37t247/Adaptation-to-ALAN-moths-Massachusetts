# Evolutionary dynamics of moths in Eastern Massachusetts

The study is aim to inverstigate the genome-environment association of nocturnal insects across environmental gradients, particularly, artificial light at night.

We extracted genomic data from fresh samples at 17 sites across the urban gradient in Eastern Massachusetts (during the summer of 2024 and 2025) to represent the spatial environmental gradient.

We extracted genomic data from museum specimens in the Museum of Comparative Zoology at Harvard University to represent the temporal environmental gradient.

In the final dataset, we selected four moth species with relatively comprehesive coverage of both spatial and temporal envrionmental gradient.

Four species are:

Crambus agitatellus
Hypena baltimoralis
Hypena scabra
Nomophila nearacrtica

Raw genomic data is deposited in the GenBank (BIOPROJECT ACCESSION NUMBER XXXXXX)

## Building ingroup reference genome

For all four species, no reference genomes are available (by June 2026). 

We used program Pseudo-it to produce ingroup reference genome from a reference genome from the same genus. 

We created a conda environment and installed Pseudo-it (https://github.com/goodest-goodlab/pseudo-it)

For each species, we used the best-quality sample with the outgroup reference genome to produce the ingroup reference genome using the script "**pseudo.sh**"


## Variant calling and quality control

We used automated bioinformatic snakemake pipeline, SNPArcher.
https://github.com/harvardinformatics/snpArcher

See folder "SNPArcher" for customized configuration and rule files. 

You can download the rerun our pipeline by directly downloading the repository.
```bash
module load Mambaforge
mamba create -c conda-forge -c bioconda -n snparcher "snakemake>=8" "python==3.11.4"
mamba activate snparcher
cd /YOUR/WORKING/DIRECTORY
git clone https://github.com/harvardinformatics/snpArcher.git
```

For each species, we created a folder "SPECIES" to store all the raw data and results.

The sample information is in /SPEIES/config/samples.csv (see "**samples.csv**" for this project). You can fill the "BioProject" column with PRJNAXXXXX to direct access the reads.

Adjust parameters in /SPECIES/profiles/slrum/config.yaml (see "**config.yaml**" for the parameters we used for this project) to optimize your capacity in slurm scheduler. 

Submit the slrum job ("**SPECIES.sh**"). This file is at /YOUR/WORKING/DIRECTORY outside of the SPECIES folders.
```bash
sbatch SPECIES.sh
```

After calling the SNPs, SNPArcher creates the raw vcf files. Create a folder "analyses" under "/SPECIES/results" and copy the raw vcf file for the subsequent analyses.

We created a conda environment, named "T2", for quality filter. In this conda environment, we installed:

vcftools (https://vcftools.sourceforge.net/)

bcftools (https://samtools.github.io/bcftools/)

plink (https://zzz.bwh.harvard.edu/plink/)

Run these analyses using the code in "**SNP_filter.sh**"
```bash
sbatch SNP_filter.sh
```

Since our dataset comprises both fresh and museum samples, we used an additional step to see if cytosime deamination affect the results.

```bash
bcftools view -e 'TYPE="snp" && ((REF="C" && ALT="T") || (REF="G" && ALT="A") || (REF="T" && ALT="C") || (REF="A" && ALT="G"))' raw.vcf.gz -O z -o transversions_only.vcf.gz
plink --vcf transversions_only.vcf.gz --threads 12 --allow-extra-chr --allow-no-sex --pca --out transversions_only_pca
```

## Contact
tangbenjamin@hotmail.com

qiantang@fas.harvard.edu
