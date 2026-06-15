#!/bin/bash
#BSUB -J O44_juicer
#BSUB -q normal
#BSUB -n 32
#BSUB -o /data/RichardLuLab/Eric/chuntao/O44/OPC.%J.out
#BSUB -e /data/RichardLuLab/Eric/chuntao/O44/OPC.%J.err
#BSUB -W 120:00
#BSUB -M 60000
#BSUB -r
#BSUB -L /bin/bash
#BSUB -cwd /data/RichardLuLab/Eric/chuntao/O44

set -euxo pipefail

module purge
module load bowtie2/2.3.4.1
module load gcc/12.2.0
module load jdk/1.8.0_201
module load htslib/1.9
module load bwa/0.7.17

export PATH=/usr/local/bwa/0.7.17/bin:/usr/local/htslib/1.9/bin:$PATH

JUICERDIR=/data/RichardLuLab/Eric/Juicer/LSF
JUICER=${JUICERDIR}/scripts/juicer.sh
TOPDIR=/data/RichardLuLab/Eric/chuntao/O44

echo "===== JOB START ====="
date
hostname
pwd

echo "===== CHECK INPUT ====="
ls -lh ${TOPDIR}/fastq

echo "===== CHECK JUICER FILES ====="
ls -lh ${JUICER}
ls -lh ${JUICERDIR}/references/hg38.fa
ls -lh ${JUICERDIR}/references/hg38.chrom.sizes
ls -lh ${JUICERDIR}/restriction_sites/hg38_MboI.txt

echo "===== CHECK SOFTWARE ====="
which bwa
bwa 2>&1 | head -5 || true
which java
which bsub

echo "===== RUN JUICER ====="

bash ${JUICER} \
  -g hg38 \
  -d ${TOPDIR} \
  -q normal \
  -l normal \
  -s MboI \
  -a "OLIG2 HiCHIP" \
  -z ${JUICERDIR}/references/hg38.fa \
  -y ${JUICERDIR}/restriction_sites/hg38_Arima.txt \
  -p ${JUICERDIR}/references/hg38.chrom.sizes \
  -D ${JUICERDIR} \
  -Q 120:00 \
  -L 120:00

echo "===== JOB END ====="
date
