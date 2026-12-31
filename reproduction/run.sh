#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
mkdir -p reproduction/results
Rscript --vanilla reproduction/restore.R "$@"
shasum -a 256 -c reproduction/sources.sha256
Rscript --vanilla reproduction/models.R
Rscript --vanilla reproduction/verify.R
