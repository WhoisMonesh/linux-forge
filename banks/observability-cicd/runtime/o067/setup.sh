#!/usr/bin/env bash
mkdir -p /opt/cicd/.github/workflows
cat <<'EOF' > /opt/cicd/.github/workflows/changelog-gen.yml
---
# Production YAML configuration (github-actions-workflow-chan | observability-cicd/o067)
alert_route_unassigned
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
