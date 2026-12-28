#!/usr/bin/env bash
mkdir -p /opt/gitops/trivy
cat <<'EOF' > /opt/gitops/trivy/oasis.yaml
---
# Production YAML configuration (trivy-security-gate-config-f | cicd-gitops-advanced/ci295)
severity:
  - CRITICAL
  - HIGH
exit-code: 1
# LEGACY_DRIFT_CI295
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
