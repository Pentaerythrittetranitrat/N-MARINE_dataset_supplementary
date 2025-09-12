# NMARINE_dataset_supplementary

## Contents

Contains all relevant files for the NeurIPS paper

- paper folder
    - Jupyter notebook to generate box-and-whiskers plot from paper and calculate values in table
    - results_nocw is mAP50 results for all experiments for each species, used to generate box-and-whiskers plot
    - results.json is full results for all runs for all experiments
n-marine_weights
    - contains best weights from each run with and without classweights
    - randomized datasets (1-4) and massaged dataset (5)
- sbatch
    - sample batch shell scripts to run baseline object detector training
- tensorboards
    - contains all tensorboards from each run
- yolov7
    - all custom yaml files that were used in training the baseline object detectors

## How to run

- pip install requirements in requirements.txt file
- Can now run notebook cells, nothing else to run really