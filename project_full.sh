# -------- PROJECT 1 --------

# 1) Print your name
$echo "Shah_Taj"

# 2) Create folder with your name
$mkdir -p Shah_Taj

# 3) Create biocomputing folder and move into it
$mkdir -p biocomputing && cd biocomputing

# 4) Download files
$wget https://raw.githubusercontent.com/josoga2/dataset-repos/main/wildtype.fna
$wget https://raw.githubusercontent.com/josoga2/dataset-repos/main/wildtype.gbk
$wget https://raw.githubusercontent.com/josoga2/dataset-repos/main/wildtype.gbk

# 5) Move .fna file to your folder
$mv wildtype.fna ../Shah_Taj/

# 6) Remove duplicate .gbk file
$rm -f wildtype.gbk.1

# 7) Check mutant/wild type and save mutant lines
$FNA_FILE="../Shah_Taj/wildtype.fna"
$MUTANT_FILE="../Shah_Taj/mutant_lines.txt"
$TATA_COUNT=$(grep -io "tata" "$FNA_FILE" | wc -l)
$TATATATA_COUNT=$(grep -io "tatatata" "$FNA_FILE" | wc -l)
$echo "Number of 'tata' occurrences: $TATA_COUNT"
$echo "Number of 'tatatata' occurrences: $TATATATA_COUNT"
$if [ $TATATATA_COUNT -gt 0 ]; then
$    echo "Mutant detected (tatatata)"
$    grep -i "tatatata" "$FNA_FILE" > "$MUTANT_FILE"
$    echo "Mutant lines saved in $MUTANT_FILE"
$    RESULT_MSG="Mutant detected: $TATATATA_COUNT 'tatatata' occurrences"
$else
$    echo "Wild type detected (only tata)"
$    RESULT_MSG="Wild type: $TATA_COUNT 'tata' occurrences"
$fi

# 8) GBK Analysis
$LINE_COUNT=$(grep -v "^>" wildtype.gbk | wc -l)
$LOCUS_LINE=$(grep "^LOCUS" wildtype.gbk)
$SOURCE_LINE=$(grep "^SOURCE" wildtype.gbk)
$GENES=$(grep "/gene=" wildtype.gbk)
$echo "Number of sequence lines (excluding headers): $LINE_COUNT"
$echo "LOCUS line: $LOCUS_LINE"
$echo "SOURCE line: $SOURCE_LINE"
$echo "Gene names:"
$echo "$GENES"

# 9) Clear terminal space
$history
$clear

# 10) List files in folders
$echo "Files in Shah_Taj folder:"
$ls ../Shah_Taj
$echo "Files in biocomputing folder:"
$ls

# -------- PROJECT 2: Conda Installation (Bioinformatics Software) --------


# 1) Activate base conda environment
$conda activate

# 2) Create a conda environment named 'funtools'
$conda create -n funtools python=3.11 -y

# 3) Activate the funtools environment
$conda activate funtools

# 4) Install Figlet (text banner tool) using conda-forge
$conda install -c conda-forge figlet -y

# 5) Run figlet with your name
$figlet Shah_Taj

# 6) Install BWA (alignment tool) via bioconda
$conda install -c bioconda bwa -y

# 7) Install BLAST (sequence search tool) via bioconda
$conda install -c bioconda blast -y

# 8) Install SAMtools (sequence file processing) via bioconda
$conda install -c bioconda samtools -y

# 9) Install BEDTools (genomic interval operations) via bioconda
$conda install -c bioconda bedtools -y

# 10) Install SPAdes (genome assembler) via bioconda
$conda install -c bioconda spades -y

# 11) Install BCFtools (variant calling) via bioconda
$conda install -c bioconda bcftools -y

# 12) Install fastp (fastq preprocessor) via bioconda
$conda install -c bioconda fastp -y

# 13) Install MultiQC (summary reports for sequencing) via bioconda
$conda install -c bioconda multiqc -y

