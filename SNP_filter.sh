#!/bin/sh 
#SBATCH --partition=serial_requeue  # partition (queue) (serial_requeue is for jobs that can be preempted)  
#SBATCH -c 12                        # this specifies the number of cores 
#SBATCH --mem=480G                  # this specifies memory in Mb, i.e. 120Gb in this case 
#SBATCH --time=3-00:00:00             # this specifies a job length of two days 
#SBATCH -J SPECIES_filter                    # add a short job name here 
#SBATCH -o SPECIES_filter.out        # stdout log   
#SBATCH -e SPECIES_filter.err        # stderr log 
#SBATCH --mail-type=ALL             # send email on job start, end, and fail 

module load Miniforge3
source activate T2

## Set working directory
cd /YOUR/WORKING/DIRECTORY/SPECIES/results/analyses

## Remove individuals
#plink --vcf raw.vcf.gz --threads 12  --remove.txt --allow-extra-chr --allow-no-sex --out SPECIES --recode vcf

# Windowed pi
vcftools --vcf SPECIES.vcf --keep muse_vcftools.txt --window-pi 10000 --out SPECIES_pi_museum_10kb

vcftools --vcf SPECIES.vcf --keep mord_vcftools.txt --window-pi 10000 --out SPECIES_pi_fresh_10kb 

# Windowed Tajima's D
vcftools --vcf SPECIES.vcf --keep muse_vcftools.txt --TajimaD 10000 --out SPECIES_TD_museum_10kb

vcftools --vcf SPECIES.vcf --keep mord_vcftools.txt --TajimaD 10000 --out SPECIES_TD_fresh_10kb

# Windowed fst
vcftools --vcf SPECIES.vcf --weir-fst-pop muse_vcftools.txt --weir-fst-pop mord_vcftools.txt --fst-window-size 10000 --out museum_vs_fresh_FST_10kb

# Make some subsets with different filters for PCA
plink --vcf SPECIES.vcf --threads 12 --allow-extra-chr --allow-no-sex --out SPECIES_g2 --recode vcf

plink --vcf SPECIES_g2.vcf --threads 12 --allow-extra-chr --allow-no-sex --geno 0 --out SPECIES_g0 --recode vcf

plink --vcf SPECIES_g2.vcf --threads 12 --allow-extra-chr --allow-no-sex --maf 0.05 --out SPECIES_g2m5 --recode vcf

plink --vcf SPECIES_g0.vcf --threads 12 --allow-extra-chr --allow-no-sex --maf 0.05 --out SPECIES_g0m5 --recode vcf

for i in *.vcf
do
plink --vcf $i --threads 12 --allow-extra-chr --allow-no-sex --pca --out ${i}_pca
done

conda deactivate

