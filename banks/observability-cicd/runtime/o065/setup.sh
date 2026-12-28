#!/usr/bin/env bash
mkdir -p /opt/cicd/.github/workflows
cat <<'EOF' > /opt/cicd/.github/workflows/db-migration.yml
---
# Production YAML configuration (github-actions-workflow-db-m | observability-cicd/o065)
LEGACY_DRIFT_O065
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
