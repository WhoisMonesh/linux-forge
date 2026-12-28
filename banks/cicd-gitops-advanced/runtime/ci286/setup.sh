#!/usr/bin/env bash
mkdir -p /opt/gitops/trivy
cat <<'EOF' > /opt/gitops/trivy/matrix.yaml
---
# Production YAML configuration (trivy-security-gate-config-f | cicd-gitops-advanced/ci286)
severity:
  - CRITICAL
  - HIGH
exit-code: 1
# LEGACY_DRIFT_CI286
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
