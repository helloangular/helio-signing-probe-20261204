#!/usr/bin/env bash
# Stub for the probe: deploys nothing. Echoes the pinned artifact to the job log (stderr).
set -euo pipefail
echo "probe: would deploy ${ARTIFACT_URI:-?} (${ARTIFACT_DIGEST:-?}) to $1; nothing deployed" >&2
