#!/bin/bash
#SBATCH --account=def-whidden
#SBATCH --cpus-per-task=8
#SBATCH --gres=gpu:1            # one GPU per array-task
#SBATCH --mem=32G
#SBATCH --time=45:00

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
python test.py --data data/testh0_marine_dataset.yaml --img 640 --batch 32 --conf 0.001 --iou 0.65 --device 0 --weights <path/to/weights/file/> --name test_dataset5