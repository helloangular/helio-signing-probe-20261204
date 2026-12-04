# helio-signing-probe-20261204

Throwaway repository. It proves, once, that the GitHub Actions workflow Helio generates
(bny.pipeline-builder/generate, delivery option artifact_signing, opa_ai 7cd73e2c) signs and
attests the published image keyless with Sigstore. Evidence only; nothing deploys anywhere.

- helio-generated/governed-release.yml: the workflow exactly as Helio rendered it.
- .github/workflows/governed-release.yml: the same file with the GHCR adaptation in GHCR-ADAPTATION.diff
  (packages: write and the job's GITHUB_TOKEN as the registry password; no PAT with write:packages exists).
