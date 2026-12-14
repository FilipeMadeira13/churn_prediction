#!/usr/bin/env bash
# Execute all notebooks in place using the local venv Python if available.
cd "$(dirname "$0")"

if [ -x venv/bin/python ]; then
    PYTHON=venv/bin/python
else
    PYTHON=python3
fi

for nb in data_cleaning main test_model; do
    "$PYTHON" -m nbconvert --execute --ExecutePreprocessor.timeout=600 --inplace "notebooks/$nb.ipynb" \
        || { echo "Failed to execute notebooks/$nb.ipynb"; exit 1; }
done
echo "All notebooks executed successfully."
