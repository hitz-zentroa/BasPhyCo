#!/bin/bash
#SBATCH --job-name=gemma-2-27b-it
#SBATCH --cpus-per-task=8
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=1
#SBATCH --mem=70GB
#SBATCH --gres=gpu:4
#SBATCH --constraint=a100
#SBATCH --time=01:00:00 #ee-hh:mm:ss
#SBATCH --output=log/gemma-2-27b-it.out
#SBATCH --error=error/gemma-2-27b-it.err
#SBATCH --mail-type=REQUEUE

BATCH_SIZE=4
NUM_GPUS=4
export VLLM_WORKER_MULTIPROC_METHOD=spawn # Flag to avoid errors with multiprocessing

MODEL="google/gemma-2-27b-it"
OUTPUT_DIR="results/gemma-2-27b-it"
GITA4CALAMITA_PREFIX="gemma-2-27b-it" # Prefix for the temporary files to allow parallel evaluations
echo "Evaluating $MODEL with $NUM_GPUS GPUs and batch size $BATCH_SIZE"
sh /path_to_scripts/evaluation_scripts/scripts/eval-instruct.sh $MODEL $BATCH_SIZE $OUTPUT_DIR $NUM_GPUS $GITA4CALAMITA_PREFIX