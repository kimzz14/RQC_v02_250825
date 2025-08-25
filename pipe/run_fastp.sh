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

fastp \
    -i       ${readDir}/${readID}_1.fastq.gz \
    -I       ${readDir}/${readID}_2.fastq.gz \
    -o result/${outDir}/${readID}-fastp_1.fastq.gz \
    -O result/${outDir}/${readID}-fastp_2.fastq.gz \
    --trim_poly_g \
    --detect_adapter_for_pe \
    -h result/${outDir}/fastp.html \
    -j result/${outDir}/fastp.json \
    1> result/${outDir}/${readID}.fastp.log \
    2> result/${outDir}/${readID}.fastp.err
