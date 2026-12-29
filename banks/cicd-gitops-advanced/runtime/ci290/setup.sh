#!/usr/bin/env bash
mkdir -p /opt/gitops/trivy
cat <<'EOF' > /opt/gitops/trivy/meteor.yaml
---
# Production YAML configuration (trivy-security-gate-config-f | cicd-gitops-advanced/ci290)
severity:
  - CRITICAL
  - HIGH
exit-code: 1
# deprecated_ci_target
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
