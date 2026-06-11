#!/bin/sh 
#SBATCH --partition=serial_requeue  # partition (queue) (serial_requeue is for jobs that can be preempted)  
#SBATCH -c 12                        # this specifies the number of cores 
#SBATCH --mem=480G                  # this specifies memory in Mb, i.e. 120Gb in this case 
#SBATCH --time=3-00:00:00             # this specifies a job length of two days 
#SBATCH -J SAMPLE_pseudo                    # add a short job name here 
#SBATCH -o SAMPLE_pseudo_%A.out        # stdout log   
#SBATCH -e SAMPLE_pseudo_%A.err        # stderr log 
#SBATCH --mail-type=ALL             # send email on job start, end, and fail 

module load Miniforge3
source activate pseudo-it-env

cd YOUR/WORKING/DIRECTORY

# Run the Python script
python3 pseudo_it.py\
    -pe1 SAMPLE_R1.fastq.gz\
    -pe2 SAMPLE_R2.fastq.gz\
    -ref OUTGROUP.fa\
    -o SAMPLE_pseudo\
    -p 12\
    --overwrite

conda deactivate