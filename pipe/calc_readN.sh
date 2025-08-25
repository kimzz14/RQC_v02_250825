readID=$1
tmpDir=tmp.readN


cp result/${readID}/${readID}_1_fastqc.zip ${tmpDir}/.
cp result/${readID}/${readID}_2_fastqc.zip ${tmpDir}/.
cp result/${readID}/${readID}-P_1_fastqc.zip ${tmpDir}/.
cp result/${readID}/${readID}-P_2_fastqc.zip ${tmpDir}/.
unzip -oq ${tmpDir}/${readID}_1_fastqc.zip -d ${tmpDir}/.
unzip -oq ${tmpDir}/${readID}_2_fastqc.zip -d ${tmpDir}/.
unzip -oq ${tmpDir}/${readID}-P_1_fastqc.zip -d ${tmpDir}/.
unzip -oq ${tmpDir}/${readID}-P_2_fastqc.zip -d ${tmpDir}/.


readN_1=$(grep 'Total Sequences' ${tmpDir}/${readID}_1_fastqc/fastqc_data.txt | awk '{print $3}')
readN_2=$(grep 'Total Sequences' ${tmpDir}/${readID}_2_fastqc/fastqc_data.txt | awk '{print $3}')

readN_P_1=$(grep 'Total Sequences' ${tmpDir}/${readID}-P_1_fastqc/fastqc_data.txt | awk '{print $3}')
readN_P_2=$(grep 'Total Sequences' ${tmpDir}/${readID}-P_2_fastqc/fastqc_data.txt | awk '{print $3}')


read1_size=$(du -bscL input/${readID}_1.fastq.gz | grep input/${readID}_1.fastq.gz | awk '{print $1}')
read2_size=$(du -bscL input/${readID}_2.fastq.gz | grep input/${readID}_2.fastq.gz | awk '{print $1}')


read1_P_size=$(du -bsc result/${readID}/${readID}-P_1.fastq.gz | grep result/${readID}/${readID}-P_1.fastq.gz | awk '{print $1}')
read2_P_size=$(du -bsc result/${readID}/${readID}-P_2.fastq.gz | grep result/${readID}/${readID}-P_2.fastq.gz | awk '{print $1}')


printf "${readID} ${read1_size} ${read2_size} ${readN_1} ${readN_2} ${readID}-P ${read1_P_size} ${read2_P_size} ${readN_P_1} ${readN_P_2}\n"