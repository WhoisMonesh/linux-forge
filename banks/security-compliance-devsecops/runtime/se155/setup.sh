#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/edge.yaml
---
# Production YAML configuration (falco-runtime-rule-edge-falc | security-compliance-devsecops/se155)
- rule: insecure_default_cfg
  desc: Unexpected shell in edge
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
