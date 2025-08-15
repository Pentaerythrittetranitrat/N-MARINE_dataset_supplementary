#!/bin/bash
#SBATCH --account=def-whidden
#SBATCH --cpus-per-task=8
#SBATCH --gres=gpu:1            # one GPU per array-task
#SBATCH --mem=32G
#SBATCH --time=8:00:00

pwd
module load StdEnv/2020
module load python/3.10
module load gcc/9.3.0
module load opencv/4.6.0
module load arrow/9.0.0
virtualenv --no-download $SLURM_TMPDIR/env
source $SLURM_TMPDIR/env/bin/activate
pip install --no-index --upgrade pip
cd yolov7
export WANDB_MODE=disabled
pip install -r "requirements.txt" --no-index
python train.py --workers 8 --device 0 --batch-size 32 --epochs 50 --data data/marine_dataset5.yaml --img 640 640 --cfg cfg/training/yolov7_marine_cfg.yaml --weights yolov7_training.pt --name train_dataset5_no_cw --hyp data/hyp.scratch.custom.yaml