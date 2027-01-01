#!/bin/sh
set -eu
shasum -a 256 -c "$(dirname "$0")/sources.sha256"
pdftoppm -f 26 -singlefile -r 144 -x 130 -y 1182 -W 752 -H 24 -png health.pdf definitions
pdftoppm -f 28 -singlefile -r 144 -x 128 -y 216 -W 312 -H 238 -png health.pdf visits
pdftoppm -f 16 -singlefile -r 144 -x 130 -y 174 -W 752 -H 154 -png health.pdf mortality
pdftoppm -f 16 -singlefile -r 144 -x 130 -y 690 -W 750 -H 100 -png health.pdf infant
pdftoppm -f 31 -singlefile -r 144 -x 130 -y 494 -W 742 -H 192 -png health.pdf banks
pdftoppm -f 3 -singlefile -r 144 -x 174 -y 1032 -W 878 -H 292 -png survey.pdf question
