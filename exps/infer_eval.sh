#!/bin/bash

cd /home/zhang/work/OST-Bench

uv sync

uv run python models/proprietary_baseline.py \
    --model_name "MiniMax-M2.5" \
    --image_root data/img \
    --save_root outputs/MiniMax-M2.5


cd /home/zhang/work/OST-Bench

uv run python evaluation/OST_evaluator.py \
    --result_dir outputs/MiniMax-M2.5
