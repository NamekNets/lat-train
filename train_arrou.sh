#!/bin/bash

echo "activating environment"
source /mnt/Shared-Storage/sid/miniconda3/bin/activate
conda activate nameknets

echo "running train_arrou.py"
CUDA_VISIBLE_DEVICES=2 python latent_at/train_arrou.py \
       --model_name meta-llama/Llama-3.2-1B-Instruct \
       --forget_prompts_json /mnt/Shared-Storage/sid/datasets/wmdp-corpora/bio-forget-corpus.jsonl \
       --candidate_layers 4 8 12 16 \
       --refusal_text "I don't know" \
       --output_dir saves/arrou_model

conda deactivate
