#!/bin/bash
#SBATCH --job-name=Llama-3.1-8B-Instruct
#SBATCH --cpus-per-task=4
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=1
#SBATCH --mem=70GB
#SBATCH --gres=gpu:4
#SBATCH --constraint=a100
#SBATCH --time=01:00:00 #ee-hh:mm:ss
#SBATCH --output=log/Llama-3.1-8B-Instruct.out
#SBATCH --error=error/Llama-3.1-8B-Instruct.err
#SBATCH --mail-type=REQUEUE

BATCH_SIZE=32
NUM_GPUS=1

MODEL="meta-llama/Llama-3.1-8B-Instruct"
OUTPUT_DIR="results/Llama-3.1-8B-Instruct"
GITA4CALAMITA_PREFIX="Llama-3.1-8B-Instruct" # Prefix for the temporary files to allow parallel evaluations
echo "Evaluating $MODEL with $NUM_GPUS GPUs and batch size $BATCH_SIZE"
sh /path_to_scripts/evaluation_scripts/scripts/eval-instruct.sh $MODEL $BATCH_SIZE $OUTPUT_DIR $NUM_GPUS $GITA4CALAMITA_PREFIX