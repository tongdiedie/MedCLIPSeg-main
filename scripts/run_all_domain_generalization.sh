#!/bin/bash
set -e

OUTPUT=$1
SEED=$2

if [ -z "$OUTPUT" ] || [ -z "$SEED" ]; then
    echo "Usage: bash scripts/run_all_domain_generalization.sh <output_dir> <seed>"
    exit 1
fi

# These choices match domain_generalization.sh
GROUPS=("BUS" "ENDO" "DERM" "BRAIN")

echo "===================================="
echo "Running all domain generalization experiments"
echo "OUTPUT: $OUTPUT"
echo "SEED: $SEED"
echo "GROUPS: ${GROUPS[*]}"
echo "===================================="

for GROUP in "${GROUPS[@]}"; do
    echo
    echo "####################################"
    echo "Domain Generalization Group: $GROUP | Seed: $SEED"
    echo "####################################"

    bash scripts/domain_generalization.sh "$OUTPUT" "$GROUP" "$SEED"
done

echo
echo "===================================="
echo "All domain generalization experiments finished."
echo "===================================="