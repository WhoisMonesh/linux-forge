#!/usr/bin/env bash
mkdir -p /opt/gitops/trivy
cat <<'EOF' > /opt/gitops/trivy/node.yaml
---
# Production YAML configuration (trivy-security-gate-config-f | cicd-gitops-advanced/ci293)
severity:
  - CRITICAL
  - HIGH
exit-code: 1
# deprecated_ci_target
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
