#!/bin/bash
set -e

OUTPUT=$1
SEED=$2

if [ -z "$OUTPUT" ] || [ -z "$SEED" ]; then
    echo "Usage: bash scripts/run_all_efficiency.sh <output_dir> <seed>"
    exit 1
fi

# Datasets used in efficiency experiments
DATASETS=("BUSI" "BTMRI" "ISIC" "Kvasir" "Covid19" "EUS")

# Data percentages used in the paper
PERCENTAGES=(10 25 50 100)

echo "===================================="
echo "Running all efficiency experiments"
echo "OUTPUT: $OUTPUT"
echo "SEED: $SEED"
echo "DATASETS: ${DATASETS[*]}"
echo "PERCENTAGES: ${PERCENTAGES[*]}"
echo "===================================="

for DATASET in "${DATASETS[@]}"; do
    for PCT in "${PERCENTAGES[@]}"; do
        echo
        echo "####################################"
        echo "Dataset: $DATASET | Data Percentage: $PCT | Seed: $SEED"
        echo "####################################"

        bash scripts/efficiency.sh "$OUTPUT" "$DATASET" "$PCT" "$SEED"
    done
done

echo
echo "===================================="
echo "All efficiency experiments finished."
echo "===================================="