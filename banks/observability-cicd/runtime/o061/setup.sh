#!/usr/bin/env bash
mkdir -p /opt/cicd/.github/workflows
cat <<'EOF' > /opt/cicd/.github/workflows/nightly-e2e.yml
---
# Production YAML configuration (github-actions-workflow-nigh | observability-cicd/o061)
LEGACY_DRIFT_O061
on: [push]
jobs:
  run:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
