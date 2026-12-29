#!/usr/bin/env bash
mkdir -p /etc/falco/rules.d
cat <<'EOF' > /etc/falco/rules.d/auto.yaml
---
# Production YAML configuration (falco-runtime-rule-auto-falc | security-compliance-devsecops/se132)
- rule: insecure_default_cfg
  desc: Unexpected shell in auto
  priority: WARNING
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
