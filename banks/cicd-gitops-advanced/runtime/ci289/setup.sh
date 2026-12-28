#!/usr/bin/env bash
mkdir -p /opt/gitops/trivy
cat <<'EOF' > /opt/gitops/trivy/mesh.yaml
---
# Production YAML configuration (trivy-security-gate-config-f | cicd-gitops-advanced/ci289)
severity:
  - CRITICAL
  - HIGH
exit-code: 1
# LEGACY_DRIFT_CI289
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
