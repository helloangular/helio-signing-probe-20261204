#!/usr/bin/env bash
# Pushes the image the Build step made (governed-app:$GITHUB_SHA) to GHCR and prints
# artifact_uri / artifact_digest for $GITHUB_OUTPUT. Everything else goes to stderr.
set -euo pipefail
repo="ghcr.io/$(printf '%s' "$GITHUB_REPOSITORY" | tr '[:upper:]' '[:lower:]')"
printf '%s' "$GHCR_TOKEN" | docker login ghcr.io --username "$GITHUB_ACTOR" --password-stdin >&2
docker tag "governed-app:${GITHUB_SHA}" "$repo:${GITHUB_SHA}" >&2
docker push "$repo:${GITHUB_SHA}" >&2
ref=$(docker inspect --format '{{index .RepoDigests 0}}' "$repo:${GITHUB_SHA}")
digest=${ref#*@}
echo "artifact_uri=$repo@$digest"
echo "artifact_digest=$digest"
