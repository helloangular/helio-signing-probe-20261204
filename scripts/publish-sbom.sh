#!/usr/bin/env bash
# Stub for the probe: records the SBOM size and hash in the job log only.
set -euo pipefail
test -s "$1"
echo "SBOM $1: $(wc -c < "$1") bytes, sha256 $(sha256sum "$1" | cut -d' ' -f1)"
