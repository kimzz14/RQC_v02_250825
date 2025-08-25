############################################################################################
threadN=$1
readDir=$2
readID=$3
############################################################################################

if [ -z ${threadN} ]; then
    echo "threadN is empty."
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

bash pipe/run_fastqc.sh      ${threadN} ${readID} ${readDir}         ${readID}_1 &
bash pipe/run_fastqc.sh      ${threadN} ${readID} ${readDir}         ${readID}_2 &

bash pipe/run_fastp.sh       ${threadN} ${readID} ${readDir}         ${readID}

bash pipe/run_fastqc.sh      ${threadN} ${readID} ./result/${readID} ${readID}-fastp_1 &
bash pipe/run_fastqc.sh      ${threadN} ${readID} ./result/${readID} ${readID}-fastp_2 &
wait
