#!/bin/bash
#SBATCH --job-name=Latxa-3.1-8B-Instruct
#SBATCH --cpus-per-task=8
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=1
#SBATCH --mem=70GB
#SBATCH --gres=gpu:4
#SBATCH --constraint=a100
#SBATCH --time=01:00:00 #ee-hh:mm:ss
#SBATCH --output=log/Latxa-3.1-8B-Instruct.out
#SBATCH --error=error/Latxa-3.1-8B-Instruct.err
#SBATCH --mail-type=REQUEUE
#SBATCH --mail-user=jaione.bengoetxea@ehu.eus

BATCH_SIZE=4
NUM_GPUS=4
export VLLM_WORKER_MULTIPROC_METHOD=spawn # Flag to avoid errors with multiprocessing

MODEL="HiTZ/Latxa-Llama-3.1-8B-Instruct"
OUTPUT_DIR="results/Latxa-3.1-8B-Instruct"
GITA4CALAMITA_PREFIX="Latxa-3.1-8B-Instruct" # Prefix for the temporary files to allow parallel evaluations
echo "Evaluating $MODEL with $NUM_GPUS GPUs and batch size $BATCH_SIZE"
sh /path_to_scripts/evaluation_scripts/scripts/eval-instruct.sh $MODEL $BATCH_SIZE $OUTPUT_DIR $NUM_GPUS $GITA4CALAMITA_PREFIX