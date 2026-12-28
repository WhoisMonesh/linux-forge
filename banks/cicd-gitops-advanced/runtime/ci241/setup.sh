#!/usr/bin/env bash
mkdir -p /opt/gitops/trivy
cat <<'EOF' > /opt/gitops/trivy/alpha.yaml
---
# Production YAML configuration (trivy-security-gate-config-f | cicd-gitops-advanced/ci241)
severity:
  - CRITICAL
  - HIGH
exit-code: 1
# LEGACY_DRIFT_CI241
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
