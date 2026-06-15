###  Trimming the reads 5bp for Arima Hic################

# R1
zcat /data/RichardLuLab/Eric/chuntao/O44/fastq/O44_R1.fastq.gz | \
awk '{
    if(NR%2==0) {print substr($1,6)}
    else {print}
}' | \
gzip > /data/RichardLuLab/Eric/chuntao/O44/fastq/O44_R1.trimmed.fastq.gz

# R2
zcat /data/RichardLuLab/Eric/chuntao/O44/fastq/O44_R2.fastq.gz | \
awk '{
    if(NR%2==0) {print substr($1,6)}
    else {print}
}' | \
gzip > /data/RichardLuLab/Eric/chuntao/O44/fastq/O44_R2.trimmed.fastq.gz