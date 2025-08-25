############################################################################################
threadN=$1
outDir=$2
readDir=$3
readID=$4

trimmomaticDir="/s3/opt/soft/Trimmomatic-0.39/adapters/"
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

trimmomatic="/s3/opt/soft/Trimmomatic-0.39/trimmomatic-0.39.jar"

java -Djava.io.tmpdir=./tmp -jar ${trimmomatic} PE \
    -threads ${threadN} \
    -phred33 \
    ${readDir}/${readID}_1.fastq.gz \
    ${readDir}/${readID}_2.fastq.gz \
    result/${outDir}/${readID}-P_1.fastq.gz \
    result/${outDir}/${readID}-U_1.fastq.gz \
    result/${outDir}/${readID}-P_2.fastq.gz \
    result/${outDir}/${readID}-U_2.fastq.gz \
    ILLUMINACLIP:${trimmomaticDir}/TruSeq3-PE-2.fa:2:30:10 \
    LEADING:3 TRAILING:3 SLIDINGWINDOW:4:15 MINLEN:95 \
    1> result/${outDir}/${readID}.trimmomatic.log \
    2> result/${outDir}/${readID}.trimmomatic.err