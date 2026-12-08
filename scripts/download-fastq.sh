#!/bin/bash

# Set error handling
set -euo pipefail

# Change to the directory that this script is saved in
cd "$(dirname "${BASH_SOURCE[0]}")"

# Define variables
study_id="SRP255885"
fastq_r1="subset-SRR11518889_1.fastq.gz"
fastq_r2="subset-SRR11518889_2.fastq.gz"
fastq_url="https://raw.githubusercontent.com/AlexsLemonade/reproducible-research/main/instructor_notes/fastq_subset"
data_dir="../data/raw/fastq/$study_id"

# Make a directory to hold FASTQ files from this study
mkdir -p $data_dir

# Print an indicator
echo "Obtaining $fastq_r1 file"

# Download the R1
curl -O $fastq_url/$fastq_r1

# Count how many lines are in the file
echo "The number of lines in $fastq_r1 is:"
gunzip -c $fastq_r1 | wc -l

# Move to where we keep the FASTQ files
mv $fastq_r1 $data_dir

# Print an indicator
echo "Obtaining $fastq_r2 file"

# Download the R2
curl -O $fastq_url/$fastq_r2

# Count how many lines are in the file
echo "The number of lines in $fastq_r2 is:"
gunzip -c $fastq_r2 | wc -l

# Move to where we keep the FASTQ files
mv $fastq_r2 $data_dir