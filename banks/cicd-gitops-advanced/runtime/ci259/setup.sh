#!/usr/bin/env bash
mkdir -p /opt/gitops/trivy
cat <<'EOF' > /opt/gitops/trivy/core.yaml
---
# Production YAML configuration (trivy-security-gate-config-f | cicd-gitops-advanced/ci259)
severity:
  - CRITICAL
  - HIGH
exit-code: 1
# LEGACY_DRIFT_CI259
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
