############################################################################################
threadN=$1
outDir=$2
readDir=$3
readID=$4
############################################################################################

if [ -z ${threadN} ]; then
    echo "threadN is empty."
    exit 1
fi

if [ -z ${outDir} ]; then
    echo "outDir is empty."
    exit 1
fi

if [ -z ${readDir} ]; then
    echo "readDir is empty."
    exit 1
fi

if [ -z ${readID} ]; then
    echo "readID is empty."
    exit 1
fi

mkdir -p result/${outDir}

#fastqc="/s3/opt/soft/FastQC/fastqc"
fastqc="fastqc"
${fastqc} \
    ${readDir}/${readID}.fastq.gz \
    -t ${threadN} \
    -f fastq \
    -o result/${outDir} \
    1> result/${outDir}/${readID}.fastqc.log \
    2> result/${outDir}/${readID}.fastqc.err
