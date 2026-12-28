#!/usr/bin/env bash
mkdir -p /opt/gitops/trivy
cat <<'EOF' > /opt/gitops/trivy/horizon.yaml
---
# Production YAML configuration (trivy-security-gate-config-f | cicd-gitops-advanced/ci275)
severity:
  - CRITICAL
  - HIGH
exit-code: 1
# LEGACY_DRIFT_CI275
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
